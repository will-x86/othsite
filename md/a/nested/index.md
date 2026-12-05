# Nested Markdown examples

[Markdown index](../../index.md) · [HTML page](../index.html) · [Code examples](../other.md) · [More extensions](./extensions.md)

## Tables

| Example | Format | Depth |
| :--- | :---: | ---: |
| [Main index](../../index.md) | Markdown | 0 |
| [HTML page](../index.html) | HTML | 1 |
| [This page](./index.md#tables) | Markdown | 2 |
| Escaped pipe \| inside a cell | Text | 2 |

Setext heading
--------------

This section uses an underlined heading. The heading below uses an explicit ID
and CSS class.

### Link target {#link-target .example}

Follow a [same-page link](#tables), an [HTML fragment one level up](../index.html#sample),
or a [Markdown fragment two levels up](../../index.md#lists).

#### Definition list

Relative link
: A link resolved from the current document's location.

Fragment
: The part of a URL following `#`.
: A fragment can identify a heading or another element with an ID.

##### Reference image

![Green hills and a pale sun][landscape]

###### Heading level six

[Visit the code examples](../other.md#code-blocks){.example-link}

[landscape]: ../../assets/sample-landscape.png "Shared local image"
