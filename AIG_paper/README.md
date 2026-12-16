# Document class AIGpaper

LaTeX document class for bachelor's theses, master's theses, thesis proposals (Exposé), seminar papers and research lab reports written at the Artificial Intelligence Group (Lehrstuhl für Künstliche Intelligenz), FernUniversität in Hagen. It provides the title page, the statement (Erklärung), the abstracts, theorem environments, the bibliography and, for proposals, a statement (Erklärung) signed by the student at the start of the thesis.

The class is based on KOMA-Script: bachelor's and master's theses use `scrreprt` and are structured in chapters (`\chapter`, `\section`, …), all other documents use `scrartcl` and are structured in sections.

## Examples

| File | Document |
|---|---|
| [AIG_bachelorthesis.tex](AIG_bachelorthesis.tex) | Bachelor's thesis (German) |
| [AIG_masterthesis.tex](AIG_masterthesis.tex) | Master's thesis (English) |
| [AIG_proposal.tex](AIG_proposal.tex) | Thesis proposal with statement (English) |
| [AIG_seminar.tex](AIG_seminar.tex) | Seminar paper (German) |
| [AIG_research_lab.tex](AIG_research_lab.tex) | Research lab report of a group (German) |

`example_content_de.tex` and `example_content_en.tex` show figures, tables, theorem environments and citations; remove the `\input` of these files from your own document.

## Class options

    \documentclass[<options>]{AIGpaper}

- `bachelor|master|proposal|seminar|researchlab`: type of the document (exactly one is required). A proposal can additionally state the degree, e.g. `[proposal,master]`.
- `english`: the document is written in English (default: German).
- `times|palatino`: font (default: Latin Modern).
- `twoside`: layout for two-sided print; blank pages are inserted after the title page and the statement, and chapters of theses start on a right-hand page.
- `binding`: adds 8mm on the inner side for binding.
- `frames`: shows the page layout frames.
- `notheorems`: does not define the theorem environments (if you define your own).

## Information on the document (preamble)

    \title{Title}
    \author{Name}                       % several authors: Name 1 \and Name 2
    \studentid{Matriculation number}    % optional
    \submissiondate{Date}               % optional, default: current month and year

For bachelor's and master's theses:

    \degreecourse{Degree course}
    \firstreviewer{Name incl. academic title}
    \firstreviewerinfo{Research group}
    \secondreviewer{Name}               % optional
    \secondreviewerinfo{Research group} % optional
    \advisor{Name}                      % optional
    \advisorinfo{Research group or external institution}

Abstracts (theses contain both, other documents the one in their language):

    \germanabstract{...}
    \englishabstract{...}

## Commands in the document

- `\maketitle`: prints the title page; for theses also the statement and both abstracts.
- `\addreferences[<bib file>]`: prints the references (default file: `references.bib`).
- `\makestatement{<number of authors>}`: statement for seminar papers and research lab reports, e.g. `\makestatement{1}` or `\makestatement{5}`; for theses it is part of `\maketitle`.
- `\makeagreement`: statement (Erklärung) at the end of a proposal in which the student confirms the rules for the thesis (guidelines, page limit, generative AI, open publication, communication, talks); print, sign and send it with the final version of the proposal.
- `\pagelimit{<pages>}`: sets the page limit, e.g. for seminar papers.

Theorem environments (numbered per chapter in theses and per section otherwise, with a common counter): `theorem`, `proposition`, `lemma`, `corollary`, `definition`, `example`, `observation`, `remark`, and `proof`.

## Page limits

The main text is counted from page 1 (arabic numbering) up to `\addreferences`, i.e. without front matter, lists, references and appendix (put the appendix after `\addreferences`). If the limit is exceeded, a warning is shown when compiling.

| Document | Limit |
|---|---|
| Bachelor's thesis | at most 40 pages |
| Master's thesis | at most 60 pages |
| Thesis proposal | 4–8 pages |
| Seminar paper, research lab report | as specified in the course (`\pagelimit`) |

A page limit should also be used: a seminar paper with a limit of 12 pages that has only 8 pages most likely lacks content.

## License

This template is subject to the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) license.
