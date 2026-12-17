%*******************************************************************************
%  AIGpaper.cls
%
%  LaTeX document class for bachelor's theses, master's theses, thesis
%  proposals, seminar papers and research lab reports written at the
%  Artificial Intelligence Group (Lehrstuhl fuer Kuenstliche Intelligenz),
%  FernUniversitaet in Hagen.
%
%  Originally adopted from WeSTthesis.cls.
%
%  Version:  v2.1
%  Date:     2026/12/16
%  License:  CC BY 4.0
%
%*******************************************************************************

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{AIGpaper}[2026/12/16 v2.1 Document class for theses, thesis proposals, seminar papers and research lab reports at the Artificial Intelligence Group, FernUniversitaet in Hagen]

%--- Options -------------------------------------------------------------------

\newif\ifenglish
\newif\ifseminar
\newif\ifproposal
\newif\ifresearchlab
\newif\ifbachelor
\newif\ifmaster
\newif\ifthesis
\newif\iftimes
\newif\ifpalatino
\newif\iftwoside
\newif\ifbinding
\newif\ifframes
\newif\ifaig@theorems \aig@theoremstrue

\DeclareOption{english}{\englishtrue}
\DeclareOption{seminar}{\seminartrue}
\DeclareOption{proposal}{\proposaltrue}
\DeclareOption{researchlab}{\researchlabtrue}
\DeclareOption{bachelor}{\bachelortrue}
\DeclareOption{master}{\mastertrue}
\DeclareOption{times}{\timestrue}
\DeclareOption{palatino}{\palatinotrue}
\DeclareOption{twoside}{\twosidetrue
  \PassOptionsToClass{twoside,cleardoublepage=empty}{scrartcl}%
  \PassOptionsToClass{twoside,cleardoublepage=empty,open=right}{scrreprt}}
\DeclareOption{binding}{\bindingtrue
  \PassOptionsToClass{BCOR=8mm}{scrartcl}\PassOptionsToClass{BCOR=8mm}{scrreprt}}
\DeclareOption{frames}{\framestrue}
\DeclareOption{notheorems}{\aig@theoremsfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{scrartcl}\PassOptionsToClass{\CurrentOption}{scrreprt}}
\ProcessOptions\relax

% A thesis is a bachelor's or master's thesis that is not a proposal; a
% proposal may additionally state the degree (e.g. [proposal,master]).
\ifproposal\else\ifbachelor\thesistrue\fi\ifmaster\thesistrue\fi\fi

\@tempcnta\z@
\ifthesis\advance\@tempcnta\@ne\fi
\ifproposal\advance\@tempcnta\@ne\fi
\ifseminar\advance\@tempcnta\@ne\fi
\ifresearchlab\advance\@tempcnta\@ne\fi
\ifnum\@tempcnta=\@ne\else
  \ClassError{AIGpaper}{Exactly one document type is required}{Use one of the class options
    bachelor, master, proposal, seminar or researchlab.}
\fi

%--- Base class and packages ---------------------------------------------------

% Theses are structured in chapters (scrreprt), all other documents in sections
% (scrartcl). The type area is computed by KOMA-Script (DIV=12).
\ifthesis
  \LoadClass[a4paper,11pt,DIV=12,bibliography=totoc]{scrreprt}
\else
  \LoadClass[a4paper,11pt,DIV=12,bibliography=totoc]{scrartcl}
\fi

\RequirePackage[T1]{fontenc}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{amsthm}
\iftimes
  \RequirePackage{newtxtext}
  \RequirePackage{newtxmath}
\else\ifpalatino
  \RequirePackage{newpxtext}
  \RequirePackage{newpxmath}
  \linespread{1.05}
\else
  \RequirePackage{lmodern}
\fi\fi

\recalctypearea  % type area for the chosen font and line spacing
\ifframes\RequirePackage[pass,showframe]{geometry}\fi
\RequirePackage{microtype}

% headings in the text font
\setkomafont{disposition}{\normalfont\bfseries}
\setkomafont{descriptionlabel}{\normalfont\bfseries}

\ifenglish
  \RequirePackage[ngerman,main=english]{babel}
\else
  \RequirePackage[english,main=ngerman]{babel}
\fi
\RequirePackage{graphicx}
\RequirePackage{titling}  % provides \thetitle and \theauthor
\RequirePackage{url}
\RequirePackage{booktabs}
\RequirePackage[font=small,labelfont=bf,tableposition=top]{caption}

% Page styles: theses get running heads (chapter/section) and page numbers on
% the outer side; all other documents only a page number.
\ifthesis
  \RequirePackage[headsepline]{scrlayer-scrpage}
  \clearpairofpagestyles
  \iftwoside\automark[section]{chapter}\else\automark{chapter}\fi
  \ohead{\headmark}
  \ofoot*{\pagemark}
  \setkomafont{pageheadfoot}{\normalfont\small\itshape}
  \setkomafont{pagenumber}{\normalfont\small}
  \pagestyle{scrheadings}
\fi

% hyperref is loaded at the end of the preamble (unless the document already
% loaded it) so that it comes after all other packages.
\AddToHook{begindocument/before}{%
  \@ifpackageloaded{hyperref}{}{\RequirePackage{hyperref}}%
  \hypersetup{hidelinks}%
  \pdfstringdefDisableCommands{\def\and{, }\let\unskip\@empty}%
  \hypersetup{pdftitle={\thetitle},pdfauthor={\theauthor}}}

%--- Language-dependent names --------------------------------------------------

% \aig@lang{<German>}{<English>}
\newcommand\aig@lang[2]{\ifenglish#2\else#1\fi}

\newcommand\aig@typename{%
  \ifbachelor\ifthesis\aig@lang{Bachelorarbeit}{Bachelor's Thesis}\fi\fi
  \ifmaster\ifthesis\aig@lang{Masterarbeit}{Master's Thesis}\fi\fi
  \ifproposal
    \ifbachelor\aig@lang{Exposé zur Bachelorarbeit}{Bachelor's Thesis Proposal}%
    \else\ifmaster\aig@lang{Exposé zur Masterarbeit}{Master's Thesis Proposal}%
    \else\aig@lang{Exposé}{Thesis Proposal}\fi\fi
  \fi
  \ifseminar\aig@lang{Seminararbeit}{Seminar Paper}\fi
  \ifresearchlab\aig@lang{Fachpraktikumsbericht}{Research Lab Report}\fi}
\newcommand\aig@faculty{\aig@lang{Fakultät für Mathematik und Informatik}{Department of Mathematics and Computer Science}}
\newcommand\aig@chair{\aig@lang{Lehrstuhl für Künstliche Intelligenz}{Artificial Intelligence Group}}
\newcommand\aig@guideurl{https://github.com/aig-hagen/aig-guidelines}

\newcommand{\monthword}{%
  \ifenglish
    \ifcase\month\or January\or February\or March\or April\or May\or June\or
    July\or August\or September\or October\or November\or December\fi
  \else
    \ifcase\month\or Januar\or Februar\or März\or April\or Mai\or Juni\or
    Juli\or August\or September\or Oktober\or November\or Dezember\fi
  \fi}

%--- Document information ------------------------------------------------------

\newcommand*\aig@degreecourse{}
\newcommand*\aig@studentid{}
\newcommand*\aig@firstreviewer{}
\newcommand*\aig@firstreviewerinfo{}
\newcommand*\aig@secondreviewer{}
\newcommand*\aig@secondreviewerinfo{}
\newcommand*\aig@advisor{}
\newcommand*\aig@advisorinfo{}
\newcommand*\aig@englishabstract{}
\newcommand*\aig@germanabstract{}
\newcommand*\aig@submissiondate{\monthword\ \the\year}

\newcommand\degreecourse[1]{\def\aig@degreecourse{#1}}
\newcommand\studentid[1]{\def\aig@studentid{#1}}
\newcommand\firstreviewer[1]{\def\aig@firstreviewer{#1}}
\newcommand\firstreviewerinfo[1]{\def\aig@firstreviewerinfo{#1}}
\newcommand\secondreviewer[1]{\def\aig@secondreviewer{#1}}
\newcommand\secondreviewerinfo[1]{\def\aig@secondreviewerinfo{#1}}
\newcommand\advisor[1]{\def\aig@advisor{#1}}
\newcommand\advisorinfo[1]{\def\aig@advisorinfo{#1}}
\newcommand\englishabstract[1]{\def\aig@englishabstract{#1}}
\newcommand\germanabstract[1]{\def\aig@germanabstract{#1}}
\newcommand\submissiondate[1]{\def\aig@submissiondate{#1}}

%--- Theorem environments ------------------------------------------------------

% Numbered per chapter (theses) or section (other documents) with a common
% counter; definitions and examples are marked by a thin bar on the left.
\ifaig@theorems
  \RequirePackage{thmtools}
  % FIX: For LaTeX 2026: https://www.overleaf.com/blog/tex-live-2026-is-now-available#thmtools-siblingnumberlikesharenumber-errors
  \@ifundefined{newcounteralias}{}{%
      \renewcommand\thmt@autorefsetup{\@xa\def\csname\thmt@envname autorefname\@xa\endcsname\@xa{\thmt@thmname}}%
  }
  % END FIX
  \RequirePackage[framemethod=default]{mdframed}
  \declaretheoremstyle[spaceabove=\topsep,spacebelow=\topsep,
    headfont=\bfseries,bodyfont=\itshape,postheadspace=0.5em]{aigplain}
  \declaretheoremstyle[spaceabove=\topsep,spacebelow=\topsep,
    headfont=\bfseries,bodyfont=\normalfont,postheadspace=0.5em]{aigdefinition}
  \declaretheoremstyle[headfont=\bfseries,bodyfont=\normalfont,postheadspace=0.5em,
    mdframed={hidealllines=true,leftline=true,linewidth=0.8pt,linecolor=black,
      innerleftmargin=0.7em,innerrightmargin=0pt,innertopmargin=0pt,
      innerbottommargin=0pt,leftmargin=0pt,rightmargin=0pt,
      skipabove=\topsep,skipbelow=\topsep}]{aigbar}
  \ifthesis
    \declaretheorem[style=aigplain,name=\aig@lang{Satz}{Theorem},numberwithin=chapter]{theorem}
  \else
    \declaretheorem[style=aigplain,name=\aig@lang{Satz}{Theorem},numberwithin=section]{theorem}
  \fi
  \declaretheorem[style=aigplain,name=Proposition,sibling=theorem]{proposition}
  \declaretheorem[style=aigplain,name=Lemma,sibling=theorem]{lemma}
  \declaretheorem[style=aigplain,name=\aig@lang{Korollar}{Corollary},sibling=theorem]{corollary}
  \declaretheorem[style=aigbar,name=Definition,sibling=theorem]{definition}
  \declaretheorem[style=aigbar,name=\aig@lang{Beispiel}{Example},sibling=theorem]{example}
  \declaretheorem[style=aigdefinition,name=\aig@lang{Beobachtung}{Observation},sibling=theorem]{observation}
  \declaretheorem[style=aigdefinition,name=\aig@lang{Bemerkung}{Remark},sibling=theorem]{remark}
\fi


%--- Page limit ----------------------------------------------------------------
% The main text is counted from page 1 (arabic numbering) up to the call of
% \addreferences, i.e. without front matter, references and appendix.

\newcommand\aig@pagelimit{0}
\newcommand\aig@pageminimum{0}
\ifthesis\ifbachelor\renewcommand\aig@pagelimit{40}\fi\ifmaster\renewcommand\aig@pagelimit{60}\fi\fi
\ifproposal\renewcommand\aig@pagelimit{8}\renewcommand\aig@pageminimum{4}\fi
% \pagelimit{<pages>}: page limit of the main text, e.g. for seminar papers
\newcommand\pagelimit[1]{\renewcommand\aig@pagelimit{#1}}

\newcommand\aig@recordmainend{%
  \if@filesw\protected@write\@auxout{}{\string\gdef\string\aig@mainpages{\the\c@page}}\fi}
\AtEndDocument{%
  \@ifundefined{aig@mainpages}{}{%
    \ifnum\aig@pagelimit>\z@
      \ifnum\aig@mainpages>\aig@pagelimit\relax
        \ClassWarningNoLine{AIGpaper}{The main text has \aig@mainpages\space pages,
          but at most \aig@pagelimit\space pages are allowed\MessageBreak
          (without front matter, references and appendix)}%
      \fi
    \fi
    \ifnum\aig@pageminimum>\z@
      \ifnum\aig@mainpages<\aig@pageminimum\relax
        \ClassWarningNoLine{AIGpaper}{The main text has only \aig@mainpages\space pages,
          but at least \aig@pageminimum\space pages are expected}%
      \fi
    \fi}}

%--- Bibliography --------------------------------------------------------------
% \addreferences[<bib file>]: ends the main text and prints the references

\newcommand{\addreferences}[1][references]{%
  \aig@recordmainend
  \ifthesis\cleardoublepage\fi
  \bibliographystyle{plain}%
  \bibliography{#1}}

%--- Statement (Erklärung) -----------------------------------------------------
% \makestatement{<number of authors>}

\newif\ifaig@plural
\newcommand\aig@sp[2]{\ifaig@plural#2\else#1\fi}
\newcounter{AuthorNumber}
\newcommand{\makestatement}[1]{%
  \clearpage
  \ifnum#1>\@ne\aig@pluraltrue\else\aig@pluralfalse\fi
  \setcounter{AuthorNumber}{#1}%
  \thispagestyle{plain}%
  \begingroup\setlength\parindent{0pt}\setlength\parskip{0.6\baselineskip}%
  \noindent{\LARGE\aig@lang{Erklärung}{Statement}}\par\bigskip
  \ifenglish
    \aig@sp{I declare that I have}{We declare that we have} written this
    \MakeLowercase{\aig@typename} independently and without unauthorised assistance by third parties.
    \aig@sp{I have}{We have} used only the sources and resources indicated and
    clearly marked all passages taken from them verbatim or in substance.
    This assurance also applies to drawings, sketches, graphical representations and program code.

    \aig@sp{I have}{We have} used tools based on generative artificial intelligence responsibly
    and in accordance with the guidelines of the Artificial Intelligence Group.
    \aig@sp{I}{We} take full responsibility for the entire content of this work.

    This work has not previously been submitted in the same or a similar form to the same
    or another examination authority and has not been published.
    By submitting the electronic version of the final work, \aig@sp{I}{we} acknowledge that it
    may be checked for plagiarism by a plagiarism detection service and that it will be
    stored exclusively for examination purposes.
  \else
    \aig@sp{Ich erkläre, dass ich}{Wir erklären, dass wir} die vorliegende Arbeit selbstständig
    und ohne unzulässige Inanspruchnahme Dritter verfasst \aig@sp{habe}{haben}.
    \aig@sp{Ich habe}{Wir haben} dabei nur die angegebenen Quellen und Hilfsmittel verwendet
    und die aus diesen wörtlich oder sinngemäß entnommenen Stellen als solche kenntlich gemacht.
    Die Versicherung selbstständiger Arbeit gilt auch für enthaltene Zeichnungen, Skizzen,
    graphische Darstellungen und Programmcode.

    Hilfsmittel auf Basis generativer künstlicher Intelligenz \aig@sp{habe ich}{haben wir}
    verantwortungsbewusst und im Einklang mit den Richtlinien des Lehrstuhls für Künstliche Intelligenz
    eingesetzt. \aig@sp{Ich trage}{Wir tragen} für den gesamten Inhalt dieser Arbeit die volle Verantwortung.

    Die Arbeit wurde bisher in gleicher oder ähnlicher Form weder derselben noch einer anderen
    Prüfungsbehörde vorgelegt und auch nicht veröffentlicht. Mit der Abgabe der elektronischen
    Fassung der endgültigen Version \aig@sp{nehme ich}{nehmen wir} zur Kenntnis, dass diese mit
    Hilfe eines Plagiatserkennungsdienstes auf enthaltene Plagiate geprüft werden kann und
    ausschließlich für Prüfungszwecke gespeichert wird.
  \fi
  \ifthesis\par
    \aig@lang{Der Veröffentlichung dieser Arbeit auf der Webseite des Lehrstuhls für Künstliche
      Intelligenz und damit dem freien Zugang zu dieser Arbeit stimme ich ausdrücklich zu.}%
    {I explicitly agree to the publication of this thesis on the website of the Artificial
      Intelligence Group and thus to its free public availability.}%
  \fi
  \ifthesis\aig@sourcestatement\fi
  \par\vspace*{\fill}%
  \loop\ifnum\value{AuthorNumber}>\z@
    \aig@signatureline{\aig@lang{Ort, Datum}{Place, date}}{\aig@lang{Unterschrift}{Signature}}%
    \addtocounter{AuthorNumber}{-1}%
  \repeat
  \vspace{2em}\endgroup}
\newcommand\aig@sourcestatement{%
  \par
  \aig@lang{Für diese Arbeit erstellte Software und angefallene Forschungsdaten
    \aig@sp{habe ich}{haben wir} quelloffen bzw. frei verfügbar gemacht.}%
  {Software created for this work and research data collected for it have been made openly
    available.}}
\newcommand\aig@signatureline[2]{%
  \par\vspace{1.5cm}\noindent\hbox to\linewidth{\dotfill}\par\nopagebreak
  \noindent{\small #1\hfill #2}\par}

%--- Statement for thesis proposals (Erklärung) -------------------------------
% \makeagreement: statement signed by the student at the end of a thesis proposal

\newcommand\aig@limittext{%
  \ifbachelor 40\aig@lang{ Seiten}{ pages}\else\ifmaster 60\aig@lang{ Seiten}{ pages}\else
  \aig@lang{40 Seiten (Bachelorarbeit) bzw.\ 60 Seiten (Masterarbeit)}%
           {40 pages (bachelor's thesis) or 60 pages (master's thesis)}\fi\fi}
\newcommand{\makeagreement}{%
  \clearpage
  \begingroup\setlength\parindent{0pt}%
  \noindent{\LARGE\aig@lang{Erklärung}{Statement}}\par\bigskip
  \ifenglish
    This proposal describes the planned thesis and is the basis of its supervision.
    With my signature I confirm that:
  \else
    Dieses Exposé beschreibt die geplante Abschlussarbeit und ist Grundlage der Betreuung.
    Mit meiner Unterschrift bestätige ich:
  \fi
  \begin{enumerate}
    \ifenglish
      \item The proposal describes the task and the goals of the thesis. Substantial changes
        are agreed upon with the supervisor.
      \item I have read the guidelines of the Artificial Intelligence Group
        (\url{\aig@guideurl}) and will follow them.
      \item The thesis is written with the \LaTeX{} template of the Artificial Intelligence
        Group. Its main text comprises at most \aig@limittext{} (without front matter,
        lists, references and appendix).
      \item I use tools based on generative artificial intelligence responsibly
        and in accordance with the guidelines. I am fully responsible for the entire content
        of the thesis.
      \item Upon completion, the thesis, all software developed for it and all research data
        will be made freely available; in particular, the thesis will be published on the
        website of the Artificial Intelligence Group. Embargo periods, non-disclosure
        agreements or similar restrictions (e.g.\ by a company) are excluded.
      \item I inform my supervisor regularly about the progress of the thesis. During the
        last month of the official working period, no further questions on the content of
        the thesis will be answered.
      \item I present my results in a 30-minute talk in the Oberseminar after submission
        (mandatory). An introductory talk of 15 minutes in English at the beginning of the
        work is recommended.
    \else
      \item Das Exposé beschreibt Aufgabenstellung und Ziele der Arbeit. Wesentliche
        Änderungen werden mit der Betreuung abgestimmt.
      \item Ich habe die Richtlinien des Lehrstuhls für Künstliche Intelligenz
        (\url{\aig@guideurl}) gelesen und beachte sie.
      \item Die Arbeit wird mit der \LaTeX-Vorlage des Lehrstuhls erstellt. Ihr Hauptteil
        umfasst höchstens \aig@limittext{} (ohne Titelei, Verzeichnisse, Literaturverzeichnis
        und Anhang).
      \item Hilfsmittel auf Basis generativer künstlicher Intelligenz setze ich
        verantwortungsbewusst und im Einklang mit den Richtlinien ein. Für den gesamten Inhalt der
        Arbeit trage ich die volle Verantwortung.
      \item Die Arbeit, die dafür entwickelte Software und die verwendeten Forschungsdaten
        werden nach Abschluss frei verfügbar gemacht; insbesondere wird die Arbeit auf der
        Webseite des Lehrstuhls veröffentlicht. Sperrvermerke, Geheimhaltungsvereinbarungen
        oder ähnliche Einschränkungen (z.\,B.\ durch ein Unternehmen) sind ausgeschlossen.
      \item Ich informiere die Betreuung regelmäßig über den Stand der Arbeit. Im letzten
        Monat der offiziellen Bearbeitungszeit werden keine inhaltlichen Fragen mehr
        beantwortet.
      \item Nach der Abgabe stelle ich die Ergebnisse in einem 30-minütigen Vortrag im
        Oberseminar vor (verpflichtend). Ein 15-minütiger Einführungsvortrag auf Englisch zu
        Beginn der Arbeit wird empfohlen.
    \fi
  \end{enumerate}
  \vspace*{\fill}%
  \aig@signatureline{\aig@lang{Ort, Datum}{Place, date}}%
    {\aig@lang{Unterschrift}{Signature}}%
  \vspace{2em}\endgroup}

%--- Abstract ------------------------------------------------------------------

\newcommand\aig@abstractheading[1]{\begin{center}\large\bfseries #1\end{center}}
\newcommand{\makeabstract}{%
  \ifthesis
    \thispagestyle{plain}%
    \begin{otherlanguage}{ngerman}
      \aig@abstractheading{Zusammenfassung}\aig@germanabstract\par
    \end{otherlanguage}
    \bigskip\bigskip
    \begin{otherlanguage}{english}
      \aig@abstractheading{Abstract}\aig@englishabstract\par
    \end{otherlanguage}
  \else
    \ifenglish\let\aig@abstract\aig@englishabstract\else\let\aig@abstract\aig@germanabstract\fi
    \ifx\aig@abstract\@empty\else
      \aig@abstractheading{\aig@lang{Zusammenfassung}{Abstract}}%
      \begin{center}\begin{minipage}{0.85\textwidth}\small\aig@abstract\end{minipage}\end{center}
    \fi
  \fi}

%--- Title page ----------------------------------------------------------------

% \aig@personrow{<label>}{<name macro>}{<info macro>}: adds a row to the list of
% examiners and advisors if the name is set
\newcommand\aig@personrows{}
\newcommand\aig@personrow[3]{%
  \ifx#2\@empty\else
    \g@addto@macro\aig@personrows{#1 & #2\\}%
    \ifx#3\@empty\else\g@addto@macro\aig@personrows{& #3\\}\fi
    \g@addto@macro\aig@personrows{\noalign{\vskip1.5mm}}%
  \fi}

% logos, faculty and chair, followed by a rule
\newcommand\aig@titlehead{%
  \noindent
  \includegraphics[height=1.0cm]{figures/Uni_hagen_logo.png}\hfill
  \includegraphics[height=1.085cm]{figures/logoaig2025_transparent.png}\par
  \vspace{1.5mm}
  \noindent{\footnotesize\aig@faculty\hfill\aig@chair}\par
  \vspace{1mm}
  \noindent\rule{\textwidth}{0.6pt}\par}
\newcommand\aig@authorblock{%
  {\large\aig@lang{vorgelegt von}{submitted by}\par}\smallskip
  {\Large\theauthor\par}
  \ifx\aig@studentid\@empty\else
    \smallskip\aig@lang{Matrikelnummer}{Student ID}~\aig@studentid\par
  \fi}

\renewcommand{\maketitle}{%
  \ifthesis
    \pagenumbering{roman}%
    \begin{titlepage}
      \raggedright
      \aig@titlehead
      \vspace*{3cm}
      {\huge\bfseries\thetitle\par}
      \vspace{1.2cm}
      {\Large\aig@typename\par}
      \vspace{2mm}
      \aig@lang{zur Erlangung des Grades}{in partial fulfilment of the requirements for the degree of}
      \emph{\ifbachelor Bachelor of Science (B.Sc.)\else Master of Science (M.Sc.)\fi}%
      \ifx\aig@degreecourse\@empty\else\ \aig@lang{im Studiengang}{in}~\aig@degreecourse\fi\par
      \vspace{2cm}
      \aig@authorblock
      \vfill
      \gdef\aig@personrows{}%
      \aig@personrow{\aig@lang{Erstgutachter:in:}{First examiner:}}\aig@firstreviewer\aig@firstreviewerinfo
      \aig@personrow{\aig@lang{Zweitgutachter:in:}{Second examiner:}}\aig@secondreviewer\aig@secondreviewerinfo
      \aig@personrow{\aig@lang{Betreuung:}{Advisor:}}\aig@advisor\aig@advisorinfo
      \noindent\rule{\textwidth}{0.4pt}\par\vspace{3mm}
      \noindent\begin{tabular}{@{}ll@{}}\aig@personrows
        \aig@lang{Abgabe:}{Submitted:} & \aig@submissiondate\\
      \end{tabular}\par
    \end{titlepage}%
    \cleardoublepage
    \makestatement{1}%
    \cleardoublepage
    \makeabstract
    \cleardoublepage
  \else
    \begingroup\raggedright
      \aig@titlehead
      \vspace{1.2cm}
      {\LARGE\bfseries\thetitle\par}
      \vspace{4mm}
      {\large\aig@typename\par}
      \vspace{6mm}
      {\Large\theauthor\par}
      \ifx\aig@studentid\@empty\else
        \smallskip\aig@lang{Matrikelnummer}{Student ID}~\aig@studentid\par
      \fi
      \smallskip\aig@submissiondate\par
      \vspace{2mm}\noindent\rule{\textwidth}{0.4pt}\par
    \endgroup
    \thispagestyle{plain}%
    \vspace{6mm}
    \makeabstract
  \fi}

\endinput
