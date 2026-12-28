#let code_fill = luma(242) // #F2F2F2

#let report(
  course_code: "",
  course_name: "",
  assignment_no: "",
  assignment_title: "",
  doc_type: "Report",
  // Author Info
  // Individual: ((name: "Ahmad Ali", reg: "FA24-BSE-012"),)
  // Group: ((name: "Ahmad Ali", reg: "FA24-BSE-012"), (name: "Abdul Kareem", reg: "FA24-BSE-123"))
  authors: (),
  instructor: "",
  date: datetime.today().display("[month repr:long] [day], [year]"),
  show_toc: false,
  show_page_numbers: false,
  // Heading numbering pattern or function; `none` turns numbering off. A
  // pattern repeats its last segment past its own depth, so `"1.1."` numbers a
  // third-level heading `1.1.1.`. A scheme that changes style per level, such
  // as `1.a.i)`, needs a function: (..nums) => numbering("1.a.i)", ..nums)
  heading_numbering: "1.1.",
  // Path to a `.tmTheme` file, or `none` to disable highlighting. Paths resolve
  // relative to this file, so the bundled theme is found inside the package.
  code_theme: "themes/monokai.tmTheme",
  body,
) = {
  let body_size = 11pt

  set page(
    paper: "a4",
    margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 2.5cm),
    numbering: none,
  )

  set text(
    font: "Redaction",
    size: body_size,
  )

  set heading(numbering: heading_numbering)
  show heading: set block(below: 1.2em, above: 1.2em)
  show heading: set text(font: "Redaction")

  // Code. Paper Mono's x-height is 0.509em against Redaction's 0.470em, so
  // 0.92x the body size gives code the same optical size as the text around it.
  // Inline and block code share one size; Typst's 0.8em default is too small.
  show raw: set text(font: "Paper Mono", size: body_size * 0.92)
  // Paper Mono's coding ligatures live in SS01 and are off by default. Disable
  // all stylistic sets so code stays literal even if one is enabled globally.
  show raw: set text(stylistic-set: none)
  // Slashed zero and single-story `a` (cv01).
  show raw: set text(slashed-zero: true, features: (cv01: 1))

  // Token colours only: Typst ignores the theme's background and foreground, so
  // the fill below still owns the block background. Highlights need a `lang` tag.
  set raw(theme: code_theme)

  // Inline code: a subtle fill that hugs the text without changing line height.
  show raw.where(block: false): box.with(
    fill: code_fill,
    inset: (x: 0.3em, y: 0pt),
    outset: (y: 0.28em),
    radius: 2pt,
  )

  // Block code: a full-width band flush with the page margins. The 8pt inset
  // pads the code inside the band on all sides.
  show raw.where(block: true): set block(
    fill: code_fill,
    width: 100%,
    inset: 8pt,
    radius: 2pt,
  )

  show math.equation: set text(font: "Libertinus Math", size: 16pt)

  set par(
    justify: true,
    leading: 1.0em,
    first-line-indent: 0pt,
    spacing: 1.5em,
  )

  show table.cell.where(y: 0): strong
  show table: set table(
    fill: (x, y) => if y == 0 { rgb("#E6E6E6") } else { none },
  )
  show table.cell: set text(size: 10pt)
  show table.cell: set par(justify: true)
  // show table.cell: set par(linebreaks: "optimized", justify: true)


  align(center)[
    #v(0.5cm)
    #image("assets/logo.png", width: 35%)
    #v(1.5em)

    #text(size: 18pt, weight: "bold")[
      COMSATS University Islamabad, Lahore Campus
    ]
    #v(0.5em)

    #text(size: 16pt, weight: "medium")[
      #course_code | #course_name
    ]
    #v(1.5em)

    #text(size: 16pt)[
      #if assignment_no != "" {
        [#doc_type \##assignment_no]
        linebreak()
        [#assignment_title]
      } else {
        [#assignment_title]
      }
    ]
    #v(3em)
  ]

  if authors.len() == 1 {
    grid(
      columns: (auto, auto),
      column-gutter: 15pt,
      row-gutter: 12pt,
      [*Name:*], [#authors.at(0).at("name")],
      [*Registration No:*], [#authors.at(0).at("reg")],
      [*Course Instructor:*], [#instructor],
      [*Date:*], [#date],
    )
  } else if authors.len() > 1 {
    align(center)[
      #text(size: 14pt, weight: "bold")[Group Members]
      #v(0.5em)

      #table(
        columns: (1fr, 1fr),
        inset: 10pt,
        align: (left, left),
        stroke: (x, y) => if y == 0 { (bottom: 0.7pt + black) } else { none },
        fill: (x, y) => if y == 0 { luma(230) } else { none },

        table.header([*Name*], [*Registration No*]),
        ..authors.map(author => (author.at("name"), author.at("reg"))).flatten(),
      )
    ]

    v(3em)

    align(center)[
      #grid(
        columns: 2,
        column-gutter: 3em,
        row-gutter: 0.5em,
        align: (right, left),

        [*Course Instructor:*], [#instructor],
        [*Date:*], [#date],
      )
    ]
  }

  pagebreak()

  // Page numbers: the cover is unnumbered, the contents page uses roman
  // numerals, and the body restarts at 1. The outline reads each target page's
  // numbering, so its entries match the footers without extra work.
  if show_toc {
    set page(numbering: if show_page_numbers { "i" } else { none })
    counter(page).update(1)
    outline(
      title: "Contents",
      indent: auto,
    )
    pagebreak()
  }

  set page(numbering: if show_page_numbers { "1" } else { none })
  counter(page).update(1)

  body
}

// A marked-off block for a final answer or result, e.g. #answer[$ x = 5 $].
// A short accent rule and a small label set the result apart without boxing it
// in. Inline content shares the label line; display math moves below the label,
// because it cannot sit on the same line and its own block spacing would
// otherwise open a gap that varies with the equation.
// Set `label: none` for a plain value.
#let answer(
  body,
  label: "Answer",
  accent: luma(110),
) = {
  let is-display-math(item) = (
    type(item) == content and item.func() == math.equation and item.block
  )
  // A markup block holding several elements arrives as a sequence, so look
  // through its children rather than only at the body itself.
  let items = if body.has("children") { body.children } else { (body,) }
  let display-math = items.any(is-display-math)

  // A display equation brings its own above/below spacing. Drop it so the gap
  // under the label stays the same whether the body is math or text.
  show math.equation.where(block: true): set block(above: 0pt, below: 0pt)

  block(
    width: 100%,
    inset: (left: 8pt, y: 2pt),
    stroke: (left: 2pt + accent),
    {
      if label != none {
        text(size: 0.82em, weight: "bold", fill: accent)[#label]
      }

      if display-math {
        if label != none {
          v(0.5em, weak: true)
        }
        body
      } else {
        if label != none {
          h(0.75em)
        }
        body
      }
    },
  )
}
