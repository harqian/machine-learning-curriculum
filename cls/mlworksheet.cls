\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mlworksheet}[2026/06/28 ML Foundations worksheet]
% Austere, Cathy/Blitzstein-style problem sheet: serif, no boxes/color,
% continuous problem numbering, blank workspace, printed blank (no answer key).
% Notes use mlnotes.cls (boxes + figures); worksheets use this.
\LoadClass[11pt]{article}

\RequirePackage[margin=1in]{geometry}
\RequirePackage{enumitem}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{pgfplots}
\pgfplotsset{compat=1.18}
\usetikzlibrary{calc}
\RequirePackage{notation}   % amsmath/amssymb/mathtools/bm + all \vv,\mat,... macros

\pagestyle{plain}
\setlength{\parindent}{0pt}

% ---- header: course line, big title, right-aligned Name rule ----
\newcommand{\worksheethead}[2]{%
  {\large\bfseries #1\par}\vspace{2pt}%
  \begin{minipage}[b]{0.66\linewidth}\LARGE\bfseries #2\end{minipage}%
  \hfill
  \begin{minipage}[b]{0.32\linewidth}\raggedleft\normalsize Name \rule{3.2cm}{0.4pt}\end{minipage}%
  \par\vspace{4pt}\hrule height 1pt\vspace{1.8em}}

% ---- test header: matches the notes masthead (Huge title + colored rule),
%      but keeps a Name bar underneath ----
\definecolor{mlink}{HTML}{1A5FB4}   % same blue as mlnotes.cls
\newcommand{\testhead}[1]{%
  {\Huge\bfseries #1}\par\vspace{0.5em}%
  {\color{mlink}\rule{\linewidth}{1.2pt}}\par\vspace{0.7em}%
  {\raggedleft\normalsize Name \rule{5cm}{0.4pt}\par}\vspace{1.6em}}

% ---- continuous problem numbering across all sections ----
\newcounter{prob}
\newcommand{\prob}{\par\medskip\refstepcounter{prob}%
  \noindent\textbf{\arabic{prob}.}\ \ignorespaces}

% ---- inline source tag, italic hint, blank workspace gap ----
\newcommand{\source}[1]{\,{\normalfont\itshape(#1)}}
\newcommand{\hint}[1]{\par\smallskip{\itshape Hint: #1}\par}
\newcommand{\workspace}[1][3cm]{\par\vspace{#1}}
