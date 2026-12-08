let is_image file_name =
  let img_ext = [| ".png"; ".jpg" |] in
  let ext = Filename.extension file_name in
  Array.exists (fun x -> x = ext) img_ext

let is_md_file file_name =
  let md_ext = [| ".md"; ".mdx" |] in
  let ext = Filename.extension file_name in
  Array.exists (fun x -> x = ext) md_ext

let file_to_html ~stylesheet_href file =
  let content = In_channel.with_open_bin file In_channel.input_all in
  if is_md_file file then
    let doc = Omd.of_string content in
    let body = Omd.to_html (Omd.toc doc @ doc) in
    Printf.sprintf
      {|<!doctype html>
    <html lang="en">
    <head>
      <meta charset="utf-8">
      <link rel="stylesheet" href="%s">
    </head>
    <body>
    %s
    </body>
    </html>
    |}
      stylesheet_href body
    (*let toc = Omd.toc doc in
    let doc = toc @ doc in*)
  else content
(*if is_md_file file then Omd.to_html (Omd.of_string content) else content*)

let create_newdir path perm =
  if not (Sys.file_exists path) then Sys.mkdir path perm

let md_to_html_ext in_path =
  if Filename.extension in_path = ".md" then
    Filename.remove_extension in_path ^ ".html"
  else in_path

let rec walk_dir ~stylesheet_href in_dir out_dir =
  let () = create_newdir out_dir 0o777 in
  if Sys.file_exists in_dir && Sys.is_directory in_dir then (
    let file_array = Sys.readdir in_dir in
    Printf.printf "%s\n" in_dir;
    Array.iter
      (fun filename ->
        let file_path = in_dir ^ "/" ^ filename in
        if Sys.is_directory file_path then
          walk_dir ~stylesheet_href:("../" ^ stylesheet_href) file_path
            (out_dir ^ "/" ^ filename)
        else (
          Printf.printf "  %s\n" filename;
          let content = file_to_html ~stylesheet_href file_path in
          let out_path = out_dir ^ "/" ^ filename in
          let out_html = md_to_html_ext out_path in
          Out_channel.with_open_bin out_html (fun oc ->
              Out_channel.output_string oc content)))
      file_array)
  else Printf.printf "%s does not exist or is not a directory.\n" in_dir

let () = walk_dir ~stylesheet_href:"styles.css" "md" "out"
