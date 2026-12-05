# Code blocks and embedded HTML

[Markdown index](../index.md) · [HTML page](./index.html) · [Nested examples](./nested/index.md)

## Code blocks

A backtick fence with an OCaml language identifier:

```ocaml
let () =
  let markdown = "# Hello\n\nThis is **bold**." in
  let document = Omd.of_string markdown in
  print_endline (Omd.to_html document)
```

A tilde fence with a Python language identifier:

~~~python
from pathlib import Path

for path in sorted(Path("md").rglob("*.md")):
    print(path)
~~~

An indented code block:

    md/
    ├── index.md
    └── a/
        ├── index.html
        └── other.md

A longer fence can contain a literal shorter fence:

````markdown
```text
This fence is part of the example.
```
````

## Embedded HTML

Inline HTML includes a <kbd>Tab</kbd> key and a <mark>highlighted phrase</mark>.

<!-- This comment is visible in the source. -->

<details>
  <summary>Reveal a note</summary>
  <p>This paragraph has <strong>HTML emphasis</strong> and a <a href="./index.html#sample">relative link</a>.</p>
</details>

<figure>
  <img src="../assets/sample-landscape.png" alt="Green hills and a pale sun" width="240" height="120">
  <figcaption>A figure embedded directly in Markdown.</figcaption>
</figure>

<pre>Raw HTML can preserve spaces:
  two spaces
    four spaces</pre>

Markdown resumes after the blank line. A fenced HTML sample then displays the
tags as source code:

```html
<p>Use &lt; and &amp; to display reserved characters.</p>
```
