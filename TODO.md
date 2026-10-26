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
