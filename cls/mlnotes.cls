% mlnotes.cls -- shared class for ML class notes / problem sets / tests
% engine: LuaLaTeX. Overleaf-portable: no shell-escape, relative paths only.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mlnotes}[2026/06/27 ML class notes]

% pass any option through to article; default 11pt letterpaper
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt,letterpaper]{article}

% ---- fonts (LuaLaTeX; default Latin Modern is always present) ----
\RequirePackage{fontspec}
\RequirePackage{microtype}

% ---- page layout ----
\RequirePackage[letterpaper,top=1in,bottom=1in,left=1.1in,right=1.1in]{geometry}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0.6em}
\linespread{1.05}

% ---- math ----
\RequirePackage{amsmath,amssymb,mathtools,bm}

% ---- palette ----
\RequirePackage{xcolor}
\definecolor{mlink}{HTML}{1A5FB4}
\definecolor{mdef}{HTML}{2E7D32}
\definecolor{mthm}{HTML}{6A1B9A}
\definecolor{mex}{HTML}{1565C0}
\definecolor{mintu}{HTML}{B8860B}
\definecolor{mwarn}{HTML}{C62828}
\definecolor{mgray}{HTML}{F4F4F6}

% ---- callout / theorem boxes ----
\RequirePackage[most]{tcolorbox}
\tcbuselibrary{theorems,skins,breakable}
\tcbset{mlbox/.style={enhanced,breakable,coltitle=white,fonttitle=\bfseries,
  boxrule=0.8pt,arc=2pt,left=6pt,right=6pt,top=4pt,bottom=4pt}}

\newtcbtheorem[number within=section]{definition}{Definition}%
  {mlbox,colback=mdef!4,colframe=mdef,%
   crefname={definition}{definitions},Crefname={Definition}{Definitions}}{def}
\newtcbtheorem[number within=section]{theorem}{Theorem}%
  {mlbox,colback=mthm!4,colframe=mthm,%
   crefname={theorem}{theorems},Crefname={Theorem}{Theorems}}{thm}
\newtcbtheorem[number within=section]{example}{Example}%
  {mlbox,colback=mex!4,colframe=mex,%
   crefname={example}{examples},Crefname={Example}{Examples}}{ex}

\newtcolorbox{intuition}[1][Intuition]%
  {mlbox,colback=mintu!6,colframe=mintu,title={#1}}
\newtcolorbox{keyidea}[1][Key idea]%
  {mlbox,colback=mlink!6,colframe=mlink,title={#1}}
\newtcolorbox{warningbox}[1][Watch out]%
  {mlbox,colback=mwarn!6,colframe=mwarn,title={#1}}
% applications panel: the single place where "why / where this is used" lives,
% set apart from the pure-mechanics main text.
\definecolor{mapp}{HTML}{00838F}
\newtcolorbox{application}[1][Where it's used]%
  {mlbox,colback=mapp!6,colframe=mapp,title={#1}}

% ---- code listings: pure LaTeX, Overleaf-safe, NO shell-escape ----
\RequirePackage{listings}
\definecolor{cdkw}{HTML}{1A5FB4}
\definecolor{cdcom}{HTML}{6E7781}
\definecolor{cdstr}{HTML}{2E7D32}
\lstdefinestyle{ml}{%
  basicstyle=\ttfamily\small,
  keywordstyle=\color{cdkw}\bfseries,
  commentstyle=\color{cdcom}\itshape,
  stringstyle=\color{cdstr},
  numberstyle=\tiny\color{cdcom},numbers=left,numbersep=8pt,
  backgroundcolor=\color{mgray},
  frame=single,framerule=0.4pt,rulecolor=\color{black!15},
  showstringspaces=false,breaklines=true,columns=fullflexible,
  language=Python,aboveskip=1em,belowskip=0.5em}
\lstset{style=ml}

% ---- lists / tables / figures ----
\RequirePackage{enumitem}
\RequirePackage{booktabs}
\RequirePackage{caption}
\captionsetup{font=small,labelfont=bf}
\RequirePackage{graphicx}
\RequirePackage{float}        % [H] = put the figure exactly here, no floating

% ---- refs (load late) ----
\RequirePackage[colorlinks=true,linkcolor=mlink,citecolor=mlink,urlcolor=mlink]{hyperref}
\RequirePackage[capitalize]{cleveref}
% teach cleveref the tcolorbox theorem counters (.cls makes @ a letter)
\crefname{tcb@cnt@definition}{definition}{definitions}
\Crefname{tcb@cnt@definition}{Definition}{Definitions}
\crefname{tcb@cnt@theorem}{theorem}{theorems}
\Crefname{tcb@cnt@theorem}{Theorem}{Theorems}
\crefname{tcb@cnt@example}{example}{examples}
\Crefname{tcb@cnt@example}{Example}{Examples}

% ---- notation + reusable illustrations (found via TEXINPUTS=./cls//) ----
\RequirePackage{notation}
\RequirePackage{illustrations}

% ---- document head for a notes/worksheet ----
% \worksheethead{course}{title}{subtitle or date}
\newcommand{\worksheethead}[3]{%
  \noindent{\large\bfseries\color{mlink}#1}\par\vspace{0.1em}
  {\Huge\bfseries #2}\par\vspace{0.35em}
  {\large\color{black!55}#3}\par\vspace{0.5em}
  {\color{mlink}\rule{\linewidth}{1.2pt}}\par\vspace{0.8em}}

% ---- boxed notation legend for the top of any document ----
\newcommand{\notationkey}{%
\begin{tcolorbox}[enhanced,colback=mgray,colframe=black!25,boxrule=0.6pt,arc=2pt,
   title=\textbf{Notation key},coltitle=black,fonttitle=\bfseries,left=6pt,right=6pt]
\small
\begin{tabular}{@{}l l @{\hskip 2.2em} l l@{}}
$x$        & scalar (plain italic)   & $\vv{x}$    & vector (bold lowercase)\\
$\mat{A}$  & matrix (bold uppercase) & $\est{x}$   & estimate / prediction (hat)\\
$\uv{x}$   & unit vector             & $\mat{A}\T$ & transpose\\
$\R^{n}$   & real $n$-vectors        & $\E[\cdot]$ & expectation\\
\end{tabular}
\end{tcolorbox}}
