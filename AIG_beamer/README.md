# Beamer theme of the Artificial Intelligence Group

Beamer theme for talks at the Artificial Intelligence Group (Lehrstuhl für Künstliche Intelligenz), FernUniversität in Hagen, e.g. in seminars and the Oberseminar. See [aig_beamer.tex](aig_beamer.tex) for an example.

    \documentclass[aspectratio=169]{beamer}
    \usetheme{aig}

The theme consists of four parts that are loaded by `\usetheme{aig}`:

| File | Content |
|---|---|
| `beamercolorthemeaig.sty` | AIG blue and ochre, light blocks |
| `beamerfontthemeaig.sty` | Fira Sans with matching sans-serif math (`newtxsf`) |
| `beamerinnerthemeaig.sty` | title page, section pages, lists, blocks |
| `beamerouterthemeaig.sty` | frame title with progress bar, footline |

## Layout

- **Title page** (`\titlepage` in a `[plain,noframenumbering]` frame): logos of the FernUniversität and the AIG, title, subtitle (e.g. the occasion of the talk), author, institute and date.
- **Section pages**: every `\section` automatically starts with a page showing its number and title; subsections get no extra page. Add an outline with `\tableofcontents` if needed.
- **Frame title** in bold AIG blue with a thin line below that fills up with the progress of the talk.
- **Footline** with author, short title, frame number and AIG logo.
- **Blocks** (`block`, `alertblock`, `exampleblock`) and the theorem environments of beamer (`definition`, `theorem`, `example`, …) have a light background and a coloured bar on the left.
- Content covered by `\pause` or overlays is invisible until it is shown.
- Frames after `\appendix` (backup slides) are not counted.

## Commands

- `\highlight[<colour>]{<text or formula>}`: highlights text or (inside `$…$`) a formula; default colour light blue, e.g. `\highlight[aigyellow!30]{text}`.
- Colours: `aigblue`, `aigyellow` (ochre), `aiggray`.
- Table columns with fixed width: `C{<width>}`, `L{<width>}`, `R{<width>}`.
- `\notsotiny`: font size between `\tiny` and `\scriptsize`.

## License

This template is subject to the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) license.
