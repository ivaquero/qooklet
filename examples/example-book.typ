#import "@local/qooklet:0.1.0": *

// Metadata for the cover, the header/footer, and the language of the built-in
// labels. A TOML dictionary works the same way: toml("info.toml").example
#let info = (
  title: "Qooklet Booklet",
  author: "ivaquero",
  header: "Qooklet Booklet",
  footer: "Qooklet Example",
  lang: "en",
)

// Calling cover() switches the document to booklet mode: B5 pages, chapter
// title pages, part pages, and a book-style table of contents.
#cover(info, date: datetime(year: 2026, month: 12, day: 14))

#epigraph(info: info)[
  A typesetting system should be as easy as plain text, and as powerful as TeX.
]

#preface(info: info)[

  This booklet is at the same time a demo and a regression test. Everything
  shown here comes from the source in `examples/example-book.typ`.

  Qooklet is inspired by #link("https://github.com/ParaN3xus/haobook")[haobook].
  Unlike haobook it does not ship side notes, so the layout stays simple and
  predictable for scientific notes and short books.
]

// Booklet mode: depth 1 lists chapters and appendices, depth 2 also lists
// first-level headings.
#contents(depth: 2, info: info)

#part-page("Guide", info: info)

#chapter(title: "Two Modes", info: info)[

  The default is note mode, meant for a single chapter or a set of lecture notes.
  Calling `cover()` activates booklet mode for the rest of the document.

  = Built-in helpers

  - Structure: `cover()`, `epigraph()`, `preface()`, `contents()`, `part-page()`.
  - Content: `chapter()` and `appendix()` style one chapter, including page
    layout, numbering, and references.
  - `chapter-style()` and `appendix-style()` are kept for documents that prefer
    `#show` rules.

  = Numbering

  Equations, figures, tables, and theorem blocks are numbered per chapter, and
  `@label` references add the localized prefix automatically (Eq., Figure, Table,
  Section).

  #tip[
    In note mode the page is A4 and chapters have no title page. In booklet mode
    the page is B5 (`paper.booklet` in `styles.toml`) and every chapter starts on
    an odd page.
  ]
]

#chapter(title: "Configuration", info: info)[

  Most helpers share three arguments: `info` for metadata, `names` for localized
  labels, and `styles` for sizes, spacing, and fonts. All of them have defaults,
  so a document can ignore them entirely.

  = Document info

  The keys are `title`, `author`, `header`, `footer`, and `lang`:

  ```toml
  [example]
  title  = "Your Booklet Name"
  author = "Your Name"
  header = ""
  footer = "Footer Text"
  lang   = "en" # "en" or "zh"
  ```

  = Localized names

  English and Chinese labels ship with the package. To add a language, pass a
  dictionary with the same shape:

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

  = Visual styles

  `styles.toml` groups keys under `paper`, `spaces`, `sizes`, and `fonts.<lang>`.
  Font values are fallback lists, so you can add the fonts of your platform
  without editing the template:

  ```toml
  [fonts.zh]
  chapter = ["KaiTi", "Kaiti SC", "STKaiti"]
  context = ["SimSun", "Songti SC"]
  ```

  #note[
    A font Typst cannot find only produces an "unknown font family" warning, then
    falls back to the default font. List an installed font first to silence it.
  ]
]

#chapter(title: "Content Examples", info: info)[

  = Theorems

  Theorem environments come from
  #link("https://github.com/OrangeX4/typst-theorion")[theorion]: `definition`,
  `theorem`, `lemma`, `corollary`, `proof`, and `remark`, plus the `tip`, `note`,
  `warning`, `caution`, and `quote` callouts.

  #theorem(title: "Bellman optimality")[

    The optimal value function $v^*(s)$ satisfies @boe.
  ] <thm-bellman>

  @thm-bellman is proved by backward induction.

  #proof[
    Sketch: move the maximization inside the expectation, then iterate.
  ]

  = Equations

  #definition(title: "Bellman Equation")[

    ...

    $
      text(v_π (s), fill: #rgb("#ff0000")) & = 𝔼[R_(t+1)|S_t = s] + γ 𝔼[G_(t+1)|S_t = s], \
                                           & = ∑_(a ∈ 𝒜) π(a|s) ∑_(r ∈ ℛ) p(r|s,a) +
                                             γ ∑_(a ∈ 𝒜) π(a|s) ∑_(s^′ ∈ 𝒮) p(s^′|s,a) v_π (s^′) \
                                           & = ∑_(a ∈ 𝒜) π(a|s) [∑_(r ∈ ℛ) p(r|s,a) r +
                                               γ ∑_(s^′ ∈ 𝒮) p(s^′|s,a) text(v_π (s^′), fill: #rgb("#ff0000"))], ∀s ∈ 𝒮
    $ <bellman>
  ]

  By @bellman, the recursion expands into the optimality form:

  $
    v(s) & = max_(π(s) ∈ ∏(s)) ∑_(a ∈ 𝒜) π(a|s)(∑_(r ∈ ℛ) p(r|s, a) r + γ ∑_(s^′ ∈ 𝒮) p(s^′|s, a) v(s^′)), quad & ∀s ∈ 𝒮 \
         & = max_(π(s) ∈ ∏(s)) ∑_(a ∈ 𝒜) π(a|s) q(s, a), quad                                                   & ∀s ∈ 𝒮
  $ <boe>

  = Tables from CSV

  ```typst
  #let csv1 = csv("islands.csv")
  #figure(
    tableq(csv1, 9, inset: 0.31em),
    caption: "Geographic Info of Islands",
    supplement: "Table",
    kind: table,
  )
  ```

  #let csv1 = csv("islands.csv")
  #figure(
    tableq(csv1, 9, inset: 0.31em),
    caption: "Geographic Info of Islands",
    supplement: "Table",
    kind: table,
  ) <islands>

  @islands uses `tableq()`, the built-in three-line table style. `code()` does the
  same job for a string or for the content of another file:

  #code("typst compile example-book.typ example-book.pdf", lang: "bash")
]

#part-page("Appendix", info: info)

#appendix(title: "References", info: info)[

  #bibliography("bib.bib", title: none)
]
