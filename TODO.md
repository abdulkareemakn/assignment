# TODO

## Heading numbering

`report(...)` currently hardcodes `set heading(numbering: "1.1.")`. A
`heading_numbering` parameter was prototyped and is commented out in `lib.typ`.
Revisit it when exam-style numbering such as `"1.a)"` is needed, and check that
deeper heading levels and the outline still number sensibly.

## Answer block

`answer()` was prototyped but the formatting is not settled. The function is
commented out in `lib.typ`. Revisit the label placement, the spacing around
display math, and the accent treatment before shipping it.

## Syntax highlighting theme

Bundle a custom `.tmTheme` and expose it through a `code_theme` parameter on
`report(...)`, applied with `set raw(theme: ...)`.

Notes gathered while setting up the code styling:

- Typst applies only the theme's token colours, never its background or
  foreground. The block background comes from `code_fill` in `lib.typ`, so the
  palette must be designed for a light `#F2F2F2` background.
- Paper Mono ships upright weights only — there is no italic file. Emphasis in
  the theme must come from colour and weight, not italics, otherwise Typst
  silently falls back to upright.
- Keep the theme small: comments, keywords, strings, numbers/constants,
  functions, types, punctuation. Extra scopes only add noise at 10pt.
