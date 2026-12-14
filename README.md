# Qooklet

Qooklet is a Typst template for scientific notes and booklet-style documents. It
provides chapter pages, front matter, localized labels, equation and figure
numbering, theorem environments, CSV tables, and styled code blocks with a small
set of configurable TOML files.

## Features

- Note mode and booklet mode:
  - note mode is the default and is useful for single chapters or lecture notes;
  - booklet mode is activated after `cover()` is called and enables book-like
    front matter, part pages, chapter pages, and appendix pages.
- Book structure helpers:
  - `cover()`, `epigraph()`, `preface()`, `contents()`, and `part-page()`;
  - `chapter()` for normal chapters;
  - `appendix()` for appendices.
- Automatic numbering:
  - equations are numbered by chapter or appendix;
  - figures and tables use localized supplements;
  - references are formatted through the template style.
- Scientific writing utilities:
  - theorem-like environments from
    [theorion](https://github.com/OrangeX4/typst-theorion);
  - running headers through
    [hydra](https://github.com/tingerrr/hydra);
  - styled raw code blocks through
    [codly](https://github.com/Dherse/codly).
- Configurable labels, fonts, page sizes, spacing, and language through TOML.

## Installation

### From Typst Universe

```typst
#import "@preview/qooklet:0.7.2": *
```

### From a Local Checkout

Clone this repository into Typst's local package directory:

- Linux:
  - `$XDG_DATA_HOME/typst/packages/local`
  - `~/.local/share/typst/packages/local`
- macOS: `~/Library/Application Support/typst/packages/local`
- Windows: `%APPDATA%/typst/packages/local`

Then import the local package:

```typst
#import "@local/qooklet:0.1.0": *
```

The local package keeps the version at `0.1.0` for development convenience.

## First document

Copy this into `main.typ` and run `typst compile main.typ main.pdf` — it is a
complete note-mode document:

```typst
#import "@preview/qooklet:0.7.2": *

#let info = (
  title: "My Note",
  author: "Your Name",
  header: "Course Name",   // left header, "" to hide
  footer: "My Note",       // right footer, page number is automatic
  lang: "en",              // "en" or "zh"
)

#chapter(title: "Bellman Equation", info: info)[

= Bellman Equation <bellman-sec>

The value function obeys @bellman.

$
  v_π(s) = 𝔼[R_(t+1) | S_t = s] + γ 𝔼[G_(t+1) | S_t = s]
$ <bellman>

#tip[ `@label` references pick up localized prefixes automatically. ]
]
```

`#chapter()` takes the body as its last argument, adds the chapter title, the
running header, and the numbering for everything inside it.

![Note mode](example.png)

## Booklet mode

Calling `cover()` switches the rest of the document to booklet mode. A typical
structure:

```typst
#import "@preview/qooklet:0.7.2": *
#let info = (title: "My Booklet", author: "Your Name", header: "",
             footer: "My Booklet", lang: "en")

#cover(info, date: datetime.today())
#epigraph(info: info)[ A quote for the opening page. ]
#preface(info: info)[ Why this book exists. ]
#contents(depth: 2, info: info)

#part-page("Main Text", info: info)
#chapter(title: "First Chapter", info: info)[ = First Section ... ]
#chapter(title: "Second Chapter", info: info)[ ... ]

#part-page("Appendix", info: info)
#appendix(title: "Proofs", info: info)[ ... ]
#appendix(title: "References", info: info)[ #bibliography("refs.bib", title: none) ]
```

Pages are B5, every chapter starts on an odd page with a title page, and page
numbering restarts at the first chapter so the front matter stays unnumbered.

![Booklet mode](example-book.png)

## What you get inside a chapter

| Need | Write | Result |
| --- | --- | --- |
| Section | `= Title` / `== Title` | note mode: `1.`, `1.1` · booklet mode: `1.1`, `1.1.1` (levels 1–2) |
| Equation | `$ ... $ <eq>` | `(1.2)`; `@eq` → “Eq. (1.2)” |
| Figure / table | `#figure(...) <f>` | `@f` → “Figure 1”, “Table 1” |
| CSV table | `#tableq(csv("d.csv"), 9)` | centered three-line table |
| Theorems | `#definition(title: "...")[...]`, `#theorem(...)`, `#lemma`, `#corollary`, `#proof`, `#remark` | numbered blocks from theorion |
| Callouts | `#tip[...]`, `#note[...]`, `#warning[...]`, `#caution[...]`, `#quote[...]` | colored side-bar blocks |
| Code | a fenced block, or `#code(read("x.yml"), lang: "yaml")` | styled block with line numbers |
| Chinese | `lang: "zh"` in `info` | 前言 / 章节 / 附录 labels, 式 / 图 / 表 prefixes, paragraph indent |

## Configuration

Most helpers accept `info`, `names`, and `styles`. All three have defaults, so a
document can ignore them; each one is also available as `default-info`,
`default-names`, and `default-styles`.

**`info`** — metadata and language: `title`, `author`, `header`, `footer`, `lang`.
Pass a dictionary (as above) or read it from your own file:
`#let info = toml("config/info.toml").example`.

**`names`** — labels for sections and blocks. English and Chinese ship with the
package; add another language by passing a dictionary with the same shape:

```toml
[sections.fr]
preface = "Préface"
chapter = "Chapitre"
content = "Table des matières"
appendix = "Annexe"
bibliography = "Bibliographie"

[blocks.fr]
algorithm = "Algorithme"
table = "Tableau"
figure = "Figure"
equation = " Eq. "
rule = "Règle"
law = "Loi"
```

**`styles`** — page size, spacing, type sizes, and fonts, grouped as `paper`
(`note`, `booklet`), `spaces` (`par-indent`, `par-leading`, `par-spacing`,
`list-indent`, `block-above`, `block-below`, `contents-indent`, in `em`), `sizes`
(in `pt`), and `fonts.<lang>`. The font roles are `chapter`, `chapter-index`,
`cover`, `author`, `date`, `math`, `epigraph`, `preface`, `contents`, `part`,
`context`, and each one is a fallback list. See
[`src/config/styles.toml`](0.1.0/src/config/styles.toml) for the defaults.

Override a single value without copying the whole file:

```typst
#let styles = (
  ..default-styles,
  paper: (..default-styles.paper, note: "a5"),
  sizes: (..default-styles.sizes, chapter: 20),
  fonts: (en: (..default-styles.fonts.en, chapter: "Georgia")),
)

#chapter(title: "Custom", info: info, styles: styles)[ ... ]
```

Keep `info.lang` in sync with a key that exists in `names` and `styles`.

## Examples

| File | Shows |
| --- | --- |
| [`examples/example.typ`](examples/example.typ) | note mode: sections, theorems, references, CSV table, callouts, code |
| [`examples/example-book.typ`](examples/example-book.typ) | booklet mode: cover, epigraph, preface, contents, parts, chapters, appendix, bibliography, configuration |

Run them from a checkout (they import `@local/qooklet:0.1.0`):

```bash
cd examples
typst compile example.typ      example.pdf
typst compile example-book.typ example-book.pdf
```

## API reference

**Structure**

- `cover(info, date: datetime.today(), styles: default-styles)` — cover page;
  activates booklet mode from this point on. `date: none` hides the date.
- `epigraph(info:, styles:)[body]` — opening quote page.
- `preface(info:, styles:, names:)[body]` — preface page, signed with `info.author`.
- `contents(depth: 1, info:, styles:)` — table of contents. Note mode: `1` lists
  level-1 headings, `2` adds level 2. Booklet mode: `1` lists chapters and
  appendices, `2` adds level-1 headings. `depth` is `1` or `2`.
- `part-page(title, info:, styles:)` — part divider page.

**Chapter**

- `chapter(title: "", info:, styles:, names:, outline-on: false, heading-depth: 3)[body]`
  — full chapter styling: page layout, header/footer, heading and equation
  numbering, reference formatting, theorem and code styling. `outline-on: true`
  prints a two-level mini outline for the chapter.
- `appendix(...)` — same as `chapter()`, with letters (`A`, `A.1`, …).
- `chapter-img(img, title: "")` — anchors an image to the bottom-right corner of
  the current page, typically a chapter title page.
- `chapter-style(...)`, `appendix-style(...)` — the same engine for `#show` rules
  (`#show: chapter-style.with(title: "...", info: info)`), with `format-refs` and
  `full-style` off. Prefer `chapter()` / `appendix()` for new documents.
- `front-matter-style(styles:)[body]`, `cover-style(styles:)[body]`,
  `contents-style(body, depth: 1, lang: "en", names:, styles:)` — lower-level
  building blocks.

**Tables, code, math**

- `tableq(data, k, inset: 0.3em, stroke-color: rgb("000"))` — `data` as returned
  by `csv()`, `k` columns.
- `table-three-line(color)`, `table-no-left-right(color)` — stroke rules for
  Typst's own `table()` when you need full control.
- `code(text, lang: "python", breakable: true, width: 100%)` — styled block from a
  string.
- `ctext(label, size: .8em, lang: "zh", ..options)` — CJK text inside a formula,
  using the configured math font.
- `bibx(bib, main: false)` — register a bibliography source; the entry marked
  `main: true` wins, otherwise the first one renders.
- Numbering helpers (`equation-numbering`, `heading-numbering-at`, `ref-style`,
  `figure-supplement-style`, `code-block-style`) are exported for custom styles.

## Notes

- If a font is missing, Typst prints `unknown font family` and falls back to the
  default font. Put an installed family first in `styles.fonts.<lang>`.
- `quote` refers to the theorion callout, not Typst's built-in `quote`.
- Booklet mode is driven by document state, so `cover()` must appear before the
  content that should be laid out as a book.

## Credits

Inspired by [haobook](https://github.com/ParaN3xus/haobook) by @ParaN3xus. Thanks
to the authors of [hydra](https://github.com/tingerrr/hydra),
[codly](https://github.com/Dherse/codly), and
[theorion](https://github.com/OrangeX4/typst-theorion).
