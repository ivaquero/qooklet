#import "@local/qooklet:0.1.0": *

// Metadata. Any dictionary with these keys works; you can also keep it in a
// TOML file:  #let info = toml("config/info.toml").example
#let info = (
  title: "Qooklet Note",
  author: "ivaquero",
  header: "Reinforcement Learning",
  footer: "Qooklet Example",
  lang: "en",
)

// `chapter()` styles one chapter: page layout, headers, heading numbering,
// equation numbering, and reference formatting. `info` fills header/footer.
#chapter(title: "Bellman Equation", info: info)[

  = Bellman Equation <sec-bellman>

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

  = Bellman Optimal Equation

  Section @sec-bellman gives the recursive form. Unrolling the maximization, and
  by @bellman, ...

  $
    v(s) & = max_(π(s) ∈ ∏(s)) ∑_(a ∈ 𝒜) π(a|s)(∑_(r ∈ ℛ) p(r|s, a) r + γ ∑_(s^′ ∈ 𝒮) p(s^′|s, a) v(s^′)), quad & ∀s ∈ 𝒮 \
         & = max_(π(s) ∈ ∏(s)) ∑_(a ∈ 𝒜) π(a|s) q(s, a), quad                                                   & ∀s ∈ 𝒮
  $ <boe>

  By @boe...

  = Case: Shortest Path of Islands

  #tip[
    `tableq()` turns CSV rows into a centered three-line table. Pass the number
    of columns as the second argument.
  ]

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

  See @islands for the raw data in `examples/islands.csv`.

  Fenced code blocks are styled automatically. `code()` does the same for a
  string or for the content of another file:

  #code("#chapter(title: 'Bellman Equation', info: info)[ ... ]", lang: "typst")
]
