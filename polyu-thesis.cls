%% PolyU Thesis LaTeX class
%% Based on the PolyU Research Postgraduate thesis format regulations for 2026/27.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{polyu-thesis}[2026/12/18 v2.3 PolyU Thesis LaTeX class]

\newif\ifpolyu@double
\newif\ifpolyu@redaccent
\polyu@doublefalse
\polyu@redaccenttrue
\DeclareOption{double}{\polyu@doubletrue}
\DeclareOption{onehalf}{\polyu@doublefalse}
\DeclareOption{blackaccent}{\polyu@redaccentfalse}
\DeclareOption{redaccent}{\polyu@redaccenttrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax

\LoadClass[12pt,a4paper,oneside,openany]{report}

% Match Lingchen's PolyU 2026/27 `book` (a4paper, 12pt, oneside) geometry
% verbatim: 390pt x 592pt text block (~36.4 mm left/right, ~44.5 mm top/bottom).
\RequirePackage[
  a4paper,
  textwidth=390pt,
  textheight=592pt,
  left=103.27pt,
  top=127.14pt,
  headheight=20pt,
  headsep=19.87pt,
  footskip=54pt
]{geometry}
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[english]{babel}
% Babel resets \contentsname at \begin{document}; keep the handbook heading.
\addto\captionsenglish{%
  \renewcommand{\contentsname}{Table of Contents}%
}
% Load theorem support before newtxmath so both agree on the proof-end symbol.
\RequirePackage{amsthm}
\RequirePackage{xpatch}
\RequirePackage{newtxtext,newtxmath}
% Use a Times-compatible serif family for text and headings.
\RequirePackage{microtype}
\RequirePackage{setspace}
\RequirePackage[table,dvipsnames]{xcolor}
\RequirePackage{graphicx}
\RequirePackage{booktabs,longtable,tabularx,array,multirow}
\RequirePackage{xltabular}
\RequirePackage{makecell}
\RequirePackage{adjustbox}
\RequirePackage{threeparttable}
% Load rotating before tablefootnote so rotation is detected.
\RequirePackage{rotating}
\RequirePackage{tablefootnote}
\RequirePackage{siunitx}
% Do not load amssymb: newtxmath already defines \Bbbk.
\RequirePackage{mathtools,bm}
\RequirePackage{caption,subcaption,float}
\RequirePackage{placeins}
\RequirePackage{pdflscape}
\RequirePackage{wrapfig}
\RequirePackage{changepage}
\RequirePackage{enumitem}
\RequirePackage{algorithm}
\RequirePackage{algpseudocode}
\counterwithin{algorithm}{chapter}
\RequirePackage{listings}
\RequirePackage{upquote}
% Use Inconsolata for source code.
\RequirePackage[scaled=0.95]{inconsolata}
\RequirePackage{csquotes}
\RequirePackage{url}
\RequirePackage{xspace}
\RequirePackage{titlesec}
\RequirePackage{fancyhdr}
\RequirePackage{hyperref}
\RequirePackage{bookmark}
\RequirePackage[nameinlink,noabbrev]{cleveref}

% Generate searchable PDF 1.7; PolyU requires PDF 1.4 or later.
\ifdefined\pdfminorversion
  \pdfminorversion=7
\fi

% Use black text throughout by default (`blackaccent`); pass `redaccent` for PolyU red links.
\definecolor{PolyURed}{HTML}{A02337}
\definecolor{PolyUGrey}{HTML}{58595B}
\definecolor{ThesisInk}{HTML}{000000}
\definecolor{ThesisPanel}{HTML}{F3F4F6}
\definecolor{ThesisRule}{HTML}{C9CDD3}

\ifpolyu@redaccent
  \colorlet{ThesisLink}{PolyURed}
\else
  \colorlet{ThesisLink}{black}
\fi

\hypersetup{
  colorlinks=true,
  linkcolor=ThesisLink,
  citecolor=ThesisLink,
  urlcolor=ThesisLink,
  filecolor=ThesisLink,
  linktoc=all,
  bookmarksnumbered=true,
  bookmarksopen=true,
  bookmarksopenlevel=2,
  pdfpagelayout=OneColumn,
  pdfdisplaydoctitle=true
}

% Keep list titles black and clickable; colour only page numbers. Hyperref has
% three title-link branches, so patch all three.
\xpatchcmd{\contentsline}
  {\Hy@toclinkstart{#2}\Hy@toclinkend}
  {\Hy@toclinkstart{\normalcolor #2}\Hy@toclinkend}
  {}
  {\ClassWarning{polyu-thesis}{Unable to neutralise a contents title link}}
\xpatchcmd{\contentsline}
  {\Hy@toclinkstart{#2}\Hy@toclinkend}
  {\Hy@toclinkstart{\normalcolor #2}\Hy@toclinkend}
  {}
  {\ClassWarning{polyu-thesis}{Unable to neutralise a contents title link}}
\xpatchcmd{\contentsline}
  {\Hy@toclinkstart{#2}\Hy@toclinkend}
  {\Hy@toclinkstart{\normalcolor #2}\Hy@toclinkend}
  {}
  {\ClassWarning{polyu-thesis}{Unable to neutralise a contents title link}}

% Keep standard baseline dot leaders in contents and float lists.

% Apply the class line-spacing option throughout the thesis.
\newcommand{\polyu@applylinespacing}{%
  \ifpolyu@double\doublespacing\else\onehalfspacing\fi
}
\AtBeginDocument{\polyu@applylinespacing}
% setspace makes floats single-spaced; apply the same rule to longtable,
% which is not a float and would otherwise inherit the body line spacing.
\AtBeginEnvironment{longtable}{\setstretch{\setspace@singlespace}}

\setlength{\parindent}{17.62pt}
\setlength{\parskip}{0pt plus 1pt}
\widowpenalty=10000
\clubpenalty=10000
\setlist{nosep}
\setcounter{secnumdepth}{3}
% Show chapters, sections, and subsections in the contents.
\setcounter{tocdepth}{2}

% Match Lingchen's caption and float layout (1.5-spaced small captions,
% top-aligned floats, generous table-caption gap).
\captionsetup{font={small,rm,stretch=1.5},labelfont={bf,rm},labelsep=period,skip=8pt}
\captionsetup[table]{position=top,skip=14pt,justification=raggedright,singlelinecheck=false}
\captionsetup[algorithm]{font={small,rm,stretch=1.5},labelfont={bf,rm},labelsep=period}
\captionsetup[lstlisting]{
  font={small,rm,stretch=1.5},
  labelfont={bf,rm},
  labelsep=period,
  justification=raggedright,
  singlelinecheck=false
}
\AtBeginEnvironment{figure}{\setstretch{1.1}}
\AtBeginEnvironment{figure*}{\setstretch{1.1}}
\setlength{\textfloatsep}{16pt plus 2pt minus 2pt}
\setlength{\floatsep}{12pt plus 2pt minus 2pt}
\setlength{\@fptop}{0pt}
\setlength{\@dblfptop}{0pt}
\setlength{\@fpsep}{12pt}
\setlength{\@dblfpsep}{12pt}
\setlength{\@fpbot}{0pt plus 1fil}
\setlength{\@dblfpbot}{0pt plus 1fil}
\sisetup{detect-all}
\graphicspath{{figures/}}
\renewcommand{\arraystretch}{1.12}

% Exact chapter heading proportions aligned with Lingchen's PolyU 2026/27 thesis.
\titleformat{\chapter}[display]
  {\normalfont\rmfamily\bfseries\color{ThesisInk}\raggedright\setstretch{1.5}}
  {\huge\chaptertitlename\ \thechapter}
  {27pt}
  {\Huge}
\titleformat{name=\chapter,numberless}[display]
  {\normalfont\rmfamily\bfseries\color{ThesisInk}\raggedright}
  {}
  {0pt}
  {\Huge}
\titlespacing*{\chapter}{0pt}{38pt}{40pt}
\titlespacing*{name=\chapter,numberless}{0pt}{33pt}{33pt}
\titleformat{\section}
  {\normalfont\Large\rmfamily\bfseries\color{ThesisInk}\raggedright}
  {\thesection}{0.7em}{}
\titleformat{\subsection}
  {\normalfont\large\rmfamily\bfseries\color{ThesisInk}\raggedright}
  {\thesubsection}{0.7em}{}
\titleformat{\subsubsection}
  {\normalfont\normalsize\rmfamily\bfseries\color{ThesisInk}\raggedright}
  {\thesubsubsection}{0.7em}{}

% Classic running heads with centered bottom page numbers on all pages.
\renewcommand{\chaptermark}[1]{\markboth{\chaptername~\thechapter.\ #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\quad #1}}
\fancypagestyle{thesis}{%
  \fancyhf{}%
  \fancyhead[L]{\small\rmfamily\nouppercase{\leftmark}}%
  \fancyfoot[C]{\rmfamily\thepage}%
  \renewcommand{\headrulewidth}{0.4pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\rmfamily\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{thesis}

\newcolumntype{L}[1]{>{\raggedright\let\newline\\\arraybackslash\hspace{0pt}}m{#1}}
\newcolumntype{C}[1]{>{\centering\let\newline\\\arraybackslash\hspace{0pt}}m{#1}}
\newcolumntype{R}[1]{>{\raggedleft\let\newline\\\arraybackslash\hspace{0pt}}m{#1}}

\newcommand{\eg}{\textit{e.g.}\xspace}
\newcommand{\ie}{\textit{i.e.}\xspace}
\newcommand{\etc}{\textit{etc.}\xspace}
\newcommand{\etal}{\textit{et~al.}\xspace}

% Mark best results in bold and runner-up results with an underline.
\newcommand{\best}[1]{\textbf{#1}}
\newcommand{\runnerup}[1]{{\rmfamily\mdseries\underline{#1}}}

% Set the standard deviation at two thirds of the current mean font size.
\newcommand{\meanstd}[2]{%
  #1{%
    \fontsize
      {\dimexpr\f@size pt*2/3\relax}
      {\dimexpr\f@baselineskip*2/3\relax}%
    \selectfont
    $\pm$#2%
  }%
}

\newtheoremstyle{thesisplain}
  {\topsep}{\topsep}{\itshape}{}% body spacing and font
  {\rmfamily\bfseries}{.}{0.5em}{}% head font and punctuation
\newtheoremstyle{thesisdefinition}
  {\topsep}{\topsep}{\normalfont}{}% body spacing and font
  {\rmfamily\bfseries}{.}{0.5em}{}% head font and punctuation
\newtheoremstyle{thesisremark}
  {\topsep}{\topsep}{\normalfont}{}% body spacing and font
  {\rmfamily\bfseries}{.}{0.5em}{}% head font and punctuation
\theoremstyle{thesisplain}
\newtheorem{theorem}{Theorem}[chapter]
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{proposition}[theorem]{Proposition}
\theoremstyle{thesisdefinition}
\newtheorem{definition}[theorem]{Definition}
\theoremstyle{thesisremark}
\newtheorem{remark}[theorem]{Remark}

\lstdefinestyle{thesis}{
  basicstyle=\small\ttfamily,
  keywordstyle=\bfseries\color{ThesisInk},
  commentstyle=\itshape\color{PolyUGrey},
  stringstyle=\color{ThesisInk},
  numbers=left,
  numberstyle=\scriptsize\ttfamily\color{PolyUGrey},
  frame=single,
  rulecolor=\color{ThesisRule},
  backgroundcolor=\color{white},
  breaklines=true,
  showstringspaces=false,
  columns=fullflexible,
  captionpos=t,
  floatplacement=htbp,
  upquote=true
}
\lstset{style=thesis}
\renewcommand{\lstlistingname}{Listing}
\renewcommand{\lstlistlistingname}{List of Listings}

% Use the thesis spacing and chapter gaps in every float list.
\pretocmd{\@chapter}{%
  \addtocontents{loa}{\protect\addvspace{10\p@}}%
  \addtocontents{lol}{\protect\addvspace{10\p@}}%
}{}{}
% Retain compact numeric labels in the printed contents, but make the PDF
% outline explicit: "Chapter 1 ..." in the main matter and
% "Appendix A ..." after \appendix.
\xpatchcmd{\NR@chapter}
  {\protect\numberline{\thechapter}#1}
  {\texorpdfstring
    {\protect\numberline{\thechapter}#1}
    {\@chapapp\space\thechapter\space#1}}
  {}
  {\ClassWarning{polyu-thesis}{Unable to format chapter bookmarks}}
% #3 runs immediately after \chapter*, while \@currentHref still names that
% heading. The table of contents is bookmarked directly because it is not an
% entry in itself. Every other front-matter list is added with
% \addcontentsline, so the printed contents and the PDF outline share one
% anchor. Do not also call \bookmark for those lists: that duplicates them.
% Slightly tighten chapter gaps in TOC to avoid sparse trailing pages (matching Lingchen).
\patchcmd{\l@chapter}{\vskip 1.0em}{\vskip 8pt}{}{%
  \ClassWarning{polyu-thesis}{Unable to tighten TOC chapter spacing}}

\newcommand{\polyu@uniformlist}[4]{%
  \begingroup
    \onehalfspacing
    \chapter*{#1}%
    #3%
    \@mkboth{#1}{#1}%
    {#4\@starttoc{#2}}%
  \endgroup
}
\renewcommand{\tableofcontents}{%
  \polyu@uniformlist{\contentsname}{toc}{%
    \bookmark[dest=\@currentHref,level=0]{\contentsname}%
  }{\small}%
}
\newcommand{\polyu@listedlist}[2]{%
  \polyu@uniformlist{#1}{#2}{%
    \addcontentsline{toc}{chapter}{#1}%
  }{}%
}
\renewcommand{\listoffigures}{\polyu@listedlist{\listfigurename}{lof}}
\renewcommand{\listoftables}{\polyu@listedlist{\listtablename}{lot}}
\newcommand{\l@algorithm}{\@dottedtocline{1}{1.5em}{2.3em}}
\renewcommand{\listofalgorithms}{\polyu@listedlist{\listalgorithmname}{loa}}
\renewcommand{\lstlistoflistings}{\polyu@listedlist{\lstlistlistingname}{lol}}

\newcommand{\thesisfrontchapter}[1]{%
  \clearpage
  \chapter*{#1}%
  \@mkboth{#1}{#1}%
  \addcontentsline{toc}{chapter}{#1}%
}

% Right-aligned declaration signature block following the 2026/27 RPg handbook
% and classic PolyU thesis layout.
\newcommand{\studentsignatureblock}{%
  \begin{flushright}
    \begingroup
    \singlespacing
    \newcommand{\polyu@declfield}[1]{%
      \makebox[5.2cm][l]{%
        \rlap{\raisebox{-1.2mm}{\rule{5.2cm}{0.4pt}}}%
        \makebox[5.2cm][c]{##1}}%
    }%
    \begin{tabular}{@{}c@{\hspace{3mm}}l@{}}
      \polyu@declfield{\studentsignature} & (Signed) \\[10mm]
      \polyu@declfield{\studentname} & (Name of student)
    \end{tabular}
    \endgroup
  \end{flushright}
}

\newcommand{\thesisfrontmatter}{%
  \clearpage
  \pagenumbering{roman}%
  \setcounter{page}{1}%
  \pagestyle{plain}%
}

\newcommand{\thesismainmatter}{%
  \clearpage
  \pagenumbering{arabic}%
  \setcounter{page}{1}%
  \pagestyle{thesis}%
}

\newcommand{\makecoverpage}{%
  \clearpage
  \thispagestyle{empty}%
  \begin{center}
    \onehalfspacing
    \setlength{\parindent}{0pt}
    \vspace*{14mm}
    {\fontsize{18}{26}\selectfont\rmfamily\MakeUppercase{\thesistitle}\par}
    \vfill
    {\Large\rmfamily\MakeUppercase{\studentname}\par}
    \vspace{16mm}
    {\Large\rmfamily\degreeabbr\par}
    \vfill
    {\fontsize{15}{22}\selectfont\rmfamily The Hong Kong Polytechnic University\par}
    \ifdualdegree
      \vspace{10mm}
      {\large\rmfamily This programme is jointly offered by The Hong Kong Polytechnic University and \partneruniversity\par}
    \fi
    \vspace{4mm}
    {\fontsize{15}{22}\selectfont\rmfamily\awardyear\par}
    \ifinitialsubmission
      \vspace{14mm}
      {\normalsize\rmfamily Initial Submission for Examination Purpose\par}
    \fi
    \vspace*{8mm}
  \end{center}
  \clearpage
}

\newcommand{\makethesistitlepage}{%
  \thispagestyle{empty}%
  \begin{center}
    \onehalfspacing
    \setlength{\parindent}{0pt}
    \vspace*{8mm}
    {\fontsize{14.4}{22}\selectfont\rmfamily The Hong Kong Polytechnic University\par}
    {\fontsize{14.4}{22}\selectfont\rmfamily\department\par}
    \ifdualdegree
      \vspace{6mm}
      {\large\rmfamily\partneruniversity\par}
      \vspace{2mm}
      {\large\rmfamily\partnerdepartment\par}
    \fi
    \vfill
    {\fontsize{17.28}{25}\selectfont\rmfamily\thesistitle\par}
    \vfill
    {\large\rmfamily\studentname\par}
    \vfill
    {\normalsize\rmfamily A thesis submitted in partial fulfilment of the requirements for\\
      the degree of \degree\par}
    \vspace{4mm}
    {\normalsize\rmfamily\initialsubmissionmonth\ \initialsubmissionyear\par}
    \vspace*{8mm}
  \end{center}
  \clearpage
}

\crefname{chapter}{Chapter}{Chapters}
\crefname{appendix}{Appendix}{Appendices}
\crefname{section}{Section}{Sections}
\crefname{figure}{Figure}{Figures}
\crefname{table}{Table}{Tables}
\crefname{equation}{Equation}{Equations}
\crefname{algorithm}{Algorithm}{Algorithms}
\crefname{theorem}{Theorem}{Theorems}
\crefname{lemma}{Lemma}{Lemmas}

\endinput
