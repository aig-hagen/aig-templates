# Poster style of the Artificial Intelligence Group

Style for scientific posters of the Artificial Intelligence Group (Lehrstuhl für Künstliche Intelligenz), FernUniversität in Hagen, based on [tikzposter](https://ctan.org/pkg/tikzposter). See [aigposter.tex](aigposter.tex) for an example; it contains settings for A1 and A0, portrait and landscape.

    \documentclass[20pt,a1paper,portrait,margin=0mm,innermargin=20mm,blockverticalspace=15mm,colspace=15mm,subcolspace=8mm]{tikzposter}
    \usepackage{aigpostersettings}

## Commands (preamble)

    \title{...}
    \author{...}
    \institute{...}
    \posterlogos{\includegraphics[height=2.3cm]{...}}  % optional further logos
    \postercontact{firstname.lastname@fernuni-hagen.de}
    \posterevent{Name of the conference}
    \posterqr{<URL>}{<caption>}                         % QR code in the footer
    \postermotif{argumentation}                         % or logic, beliefchange, learning, inconsistency, none
    \posterstripe                                       % optional

## License

This template is subject to the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) license.
