---
title: Markdown extension examples
tags: [markdown, examples]
---

# Markdown extension examples

[Markdown index](../../index.md) · [Nested examples](./index.md) · [Code examples](../other.md)

This page uses syntax from several Markdown dialects. Rendering depends on which
extensions are enabled. The YAML at the top is an example of front matter.

## GitHub-flavored syntax

- [x] Add a Markdown index
- [x] Link to an HTML page
- [ ] Try rendering the examples

The sample moved from ~~the root~~ to a nested directory.

A bare URL is automatically linked by some renderers: https://example.com/.

## Footnotes

A footnote can contain text and a link.[^details]

[^details]: See the [nested examples](./index.md#tables) for a table.

## Alerts

> [!NOTE]
> The HTML page links back to the Markdown index.

## Math

Inline math: $a^2 + b^2 = c^2$.

$$
\sum_{k=1}^{n} k = \frac{n(n+1)}{2}
$$

## Other inline extensions

Subscript: H~2~O. Superscript: 2^8^. Highlight: ==marked text==. Emoji: :sparkles:.
