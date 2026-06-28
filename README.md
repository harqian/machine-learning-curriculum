# ML class materials (LaTeX)

Lecture notes, problem sets, and tests for a machine-learning class. The early
material is **math + data fundamentals** (vectors, matrices, probability, code
examples), not ML algorithms. Goals: strong illustrations, consistent notation,
and math that is correct and unambiguous.

## Build

```bash
./build.sh notes/linear-algebra.tex      # -> build/linear-algebra.pdf
```

No `latexmk` required — `build.sh` runs LuaLaTeX twice (resolves refs) with the
shared `cls/` folder on `TEXINPUTS`. Open `build/linear-algebra.pdf` to review.

## Structure

```
cls/mlnotes.cls        shared class: layout, fonts, colors, callout/theorem boxes, code style
cls/notation.sty       SINGLE SOURCE OF TRUTH for math notation (edit conventions here once)
cls/illustrations.sty  reusable TikZ/pgfplots figures (e.g. \simplemlp{3}{5}{2})
notes/                 lecture notes  (fundamentals, linear-algebra, single-variable-calculus,
                       vector-calculus, matrix-calculus, other-operations, probability-statistics)
psets/  tests/         later
build/                 generated PDFs + logs (gitignore-able)
latexmkrc              pins engine + paths so local == Overleaf
build.sh               2-pass LuaLaTeX wrapper
```

## Notation convention

Defined in `cls/notation.sty`; rendered as a key box via `\notationkey`.

| symbol | meaning | macro |
|---|---|---|
| `x` | scalar | plain italic |
| **x** | vector (bold lowercase) | `\vv{x}` |
| **A** | matrix (bold uppercase) | `\mat{A}` |
| x̂ | estimate / prediction | `\est{x}` |
| x̂ | unit vector | `\uv{x}` |
| Aᵀ | transpose | `\T` |

Greek vectors use `\bvec{\mu}` (bold). Also: `\norm{}`, `\abs{}`, `\inner{}{}`
(auto-sizing), `\E`, `\Var`, `\argmin`, `\grad`, `\softmax`, `\relu`, `\R \N \Z`.

## Authoring

```latex
\documentclass[11pt]{mlnotes}
\begin{document}
\worksheethead{Course}{1\quad Title}{subtitle}
\notationkey
\section{...}
\begin{definition}{Title}{label} ... \end{definition}   % boxed, numbered, \cref-able as def:label
\begin{theorem}{Title}{label} ... \end{theorem}          % thm:label
\begin{example}{Title}{label} ... \end{example}          % ex:label
\begin{intuition} ... \end{intuition}                     % unnumbered callouts
\begin{keyidea} ... \end{keyidea}
\begin{warningbox} ... \end{warningbox}
\begin{lstlisting}[caption={...}] ... \end{lstlisting}    % code (Python by default)
\end{document}
```

## Overleaf portability

Built to port unchanged: no `--shell-escape` (uses `listings`, not `minted`),
relative paths only, engine pinned in `latexmkrc`. To use Overleaf later: zip the
folder and upload, then set Menu → Settings → Compiler = LuaLaTeX and a matching
TeX Live version. Sync is not wired (local-only for now).

## Toolchain

BasicTeX 2026 + LuaLaTeX. Missing CTAN packages are installed into the user tree
(`~/Library/texmf`, no sudo) via `tlmgr --usermode install <pkg>`.
