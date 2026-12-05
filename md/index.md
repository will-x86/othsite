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
