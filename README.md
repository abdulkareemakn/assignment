# Assignment

A personal [Typst](https://typst.app/) template for COMSATS University Islamabad, Lahore Campus assignments and reports.

## Install

From this repository, install the package locally:

```sh
./install.sh
```

This installs `@local/assignment:0.7.0`. Create a new assignment project with Typst:

```sh
typst init @local/assignment:0.7.0 my-assignment
```

Edit `my-assignment/main.typ`, then compile it:

```sh
typst compile my-assignment/main.typ
```

## Customize

Set the `report.with` values in `main.typ`. `authors` accepts either one record or multiple records for a group submission.

## Headings

Headings are numbered `1.1.` by default. Change the pattern, or turn numbering off, with `heading_numbering`:

```typ
#show: report.with(
  // ...the usual fields...
  heading_numbering: "1.a)", // or `none`
)
```

Typst repeats a pattern's last segment beyond its depth, so `"1.1."` numbers a third-level heading `1.1.1.`. A scheme that changes style per level, such as `1.a.i)`, needs a numbering function instead:

```typ
heading_numbering: (..nums) => numbering("1.a.i)", ..nums),
```

The table of contents follows whichever numbering is in use.

## Answer blocks

`answer()` sets a result apart with a short accent rule and a small label:

```typ
#import "@local/assignment:0.7.0": report, answer

#answer[$ x = 5 $]
```

Inline content shares the label line; display math moves below it, where it keeps one controlled gap instead of inheriting its own block spacing. The label text and the left rule share the `accent` colour:

```typ
#answer([The series diverges.], label: [Result], accent: rgb("#8a5a2b"))
#answer([$ e^(i pi) + 1 = 0 $], label: none)
```

## Typography

Body text is Redaction at 11pt. Code uses Paper Mono at 92% of the body size, which matches Redaction's x-height (0.509em against 0.470em). Coding ligatures are disabled so code stays literal, and the slashed zero and single-story `a` variants are enabled.

Inline code sits in a subtle box, and block code gets a full-width band in the same light grey.

Fenced blocks with a language tag are syntax highlighted. Only token colours are applied — Typst ignores a theme's background and foreground, so the block keeps the template's grey fill. Override it with the `code_theme` parameter:

```typ
#show: report.with(
  // ...the usual fields...
  code_theme: none, // or "themes/my-theme.tmTheme"
)
```

The bundled theme lives in `themes/monokai.tmTheme`.

Page margins are 2cm top and bottom, 2.5cm left and right. That gives a 16cm measure, roughly 94 characters per line at 11pt.

When `show_page_numbers` is enabled, the title page remains unnumbered. With `show_toc` on, the contents page is numbered `i` and the body restarts at 1; without it, the body starts at 1 directly. Contents entries match the footers on the pages they point to. A bibliography at the end of the body simply continues the body's numbering.
