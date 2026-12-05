let rec walk_dir dir =
  if Sys.file_exists dir && Sys.is_directory dir then (
    let file_array = Sys.readdir dir in
    Printf.printf "%s\n" dir;
    Array.iter
      (fun filename ->
        let full_path = dir ^ "/" ^ filename in
        if Sys.is_directory full_path then walk_dir full_path
        else Printf.printf "  %s\n" filename)
      file_array)
  else Printf.printf "'%s' does not exist or is not a directory.\n" dir

let () = walk_dir "md";;

let markdown = "# # Hello World\n\nThis is **bold** text." in
let document = Omd.of_string markdown in
let html = Omd.to_html document in
print_endline html
