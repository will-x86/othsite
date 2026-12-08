# Markdown examples

- [HTML page](./a/index.html)
- [Code blocks and embedded HTML](./a/other.md)
- [Tables and definition lists](./a/nested/index.md)
- [Markdown extensions](./a/nested/extensions.md)
- [Jump to lists](#lists)

## Inline formatting

Write *italic* or _italic_, **bold** or __bold__, and ***bold italic***. Use
`Omd.of_string` for inline code and double backticks for ``a literal `backtick` ``.
Escape punctuation with a backslash: \*asterisks\*, \[brackets\], and \#.
HTML entities work too: &copy;, &amp;, and &#x2605;.

This paragraph contains
a soft line break. This line ends with a backslash.\
This line ends with two spaces.  
Both produce hard line breaks.

## Lists

- An unordered item
  - A nested item
  - A second nested item
- Another unordered item

3. An ordered list starting at three
4. A second ordered item

   A second paragraph in the same item makes this a loose list.

5. A final ordered item

## Blockquotes

> A blockquote can contain **formatting** and multiple paragraphs.
>
> > It can contain another blockquote, too.
>
> - It can also contain a list.

---

## Links and images

Open the [HTML example](./a/index.html "A standalone HTML page"), the
[nested directory][nested], or the [HTML fragment][]. A shortcut reference
works too: [code examples].

Autolinks: <https://example.com/> and <hello@example.com>.

![Sample landscape with green hills and a pale sun](./assets/sample-landscape.png "Local PNG asset")

[nested]: ./a/nested/index.md
[HTML fragment]: ./a/index.html#sample
[code examples]: ./a/other.md#code-blocks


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
