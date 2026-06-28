@README.md

# Agent notes

Operational facts not in the README.

## Project goal and scope
- This repo is the teaching material for a high-school machine-learning class at Nueva (Intro ML in the fall semester, Advanced ML in the spring), co-designed by Harrison with the teacher **Matt Hesby**. Harrison designs and builds the materials; Matt teaches and sets direction.
- Near-term deliverable: a front-loaded **~3-week "fundamentals boot camp"** of pure-math + data + library-use teaching docs, taught *before* any machine-learning models. Students are expected to genuinely know it (there are real, mostly formative, tests).
- The model roadmap comes *after* the boot camp, as separate docs (not the math docs): single-step (linear regression, k-nearest-neighbors, principal component analysis) → iterative (linear regression, random forest, gradient-boosted trees) → deep neural network + convolutional network with backpropagation → maybe generative-adversarial / recurrent nets / a glance at transformers or recent generative models. Nothing deep on transformers.
- **Audience: incoming math is weak** (roughly "math 2–3"; few have seen linear algebra or calculus; some have not done pre-calc). Design for maximum simplicity.
- The goal is **operational understanding**: be able to do a single step of each computation confidently. NOT theorems, proofs, or deep intuition. Prune heavily.

## The docs (teaching order)
- `notes/fundamentals.tex` — essential notation taught before everything: subscripts, the `⋯`/`⋮` "keep going" dots, reading a long sum, Greek-letters-as-names, and function notation `f(x)`. Grows as more bedrock notation turns up.
- `notes/linear-algebra.tex`, `notes/single-variable-calculus.tex`, `notes/vector-calculus.tex`, `notes/matrix-calculus.tex` — the core math docs. **Pure math, zero model framing** (linear regression and friends live in later model docs).
- `notes/matrix-calculus.tex` teaches the matrix/vector derivative *machinery* only (`∇(aᵀx)=a`, `∇(xᵀx)=2x`, `∇(xᵀAx)=2Ax`, combining them, setting a gradient to zero). **No backprop and no worked model derivations** — it deliberately stops short of deriving the ridge / normal-equation solution; that application belongs in a model doc.
- `notes/other-operations.tex` — exponential / log / sigmoid / ReLU / softmax, plus trace, determinant, diagonal, symmetric. A useful-extras sidecar.
- `notes/probability-statistics.tex` — a little probability, mean, variance, covariance, the covariance matrix. Depends only on linear algebra (not calculus), but placed late in the sequence.
- Teaching order: fundamentals → linear algebra → single-variable calculus → vector calculus → matrix calculus → other operations → probability & statistics.
- Planned, not yet written: a **data** doc, a **library/programming** doc (NumPy / pandas / matplotlib / scikit-learn basics), a distilled terse **reference** cheat-sheet (built FROM the teaching docs, not hand-synced), and a **misc-jargon appendix** (norm, Hadamard, inner product, scalar, scaling — the formal names we omit, for talking to other ML people).
- Planned per-section feature (not built yet): each section gets a separate, visually set-apart **applications box** holding all the "why / where this is used" content. Extract any application or motivation prose out of the main text and into the box, so the box is the single place a reader goes for applications; the main text stays pure mechanics.

## Teaching register (canonical spec: `TEACHING.md` — read it before authoring or editing any doc)
- **Show and do, don't tell.** Define the symbols, show the object in bracket form, show the expansion, compute. The math explains itself; no motivational preamble, no filler sentences ("Here is the key move" is banned).
- **No avoidable jargon, no acronyms** (or expand every one, every use). "length" not "norm", "elementwise" not "Hadamard", "data matrix" not "design matrix", "dot product" only. Formal names live in the jargon appendix.
- **Concrete over abstract:** specific numbers (a "2 by 3 matrix", never "an m by n matrix").
- **Tiny, easy, self-contained examples, lots of them.** Every concept ends in a "Try it" the student does; answers collected at the back so they retrieve before checking.
- **Figures fully labeled:** integer ticks with numbers, light gridlines, labeled points and curves. Never make a beginner infer a coordinate. Illustrate an interesting point with a figure instead of stating it.
- **Be transparent in calculations.** Show the intermediate steps (`2x-4=0` → `2x=4` → `x=2`), don't jump to the answer; and when a worked step leans on algebra past "math 2" (no precalc), spell it out. The audience has weak algebra.
- **Operational only; prune heavily.** No proofs, no analysis, no deep-intuition detours. A small contained subset of each field.
- **Math docs stay pure math; models come later as separate docs.** Do not thread linear regression / neural nets into the math docs (matrix-calculus is the one exception).
- Bold key terms. Never em dashes.

## How we collaborate (this project)
- Harrison iterates fast and **interrupts readily**; the interrupt IS the correction — acknowledge it, don't redo the interrupted action, pivot.
- He gives **precise per-doc feedback**; apply each accepted rule to *every* doc, not just the one he flagged.
- **`TEACHING.md` is Harrison's doc. Read it; do not write to it on your own** — only add a line when he explicitly tells you to. He maintains the register there; your job is to follow it.
- **Verify by building and reading the PDF** (`./build.sh notes/x.tex`, then actually look at the rendered pages). A clean compile is not a correct output, especially for figures.
- **Never present unverified claims as established** (he caught me "reviewing" the source list from memory as if I'd read it — read/fetch the actual thing).
- **Prefer filling gaps** (used-but-not-taught, needed-but-skipped) over adding new comprehensive topics. When unsure, less.
- He **reframes scope down** when I over-build. This is a tight 3-week foundation for weak students, not comprehensive ML.

## Build environment
- Engine: **LuaLaTeX** (BasicTeX 2026 at `/usr/local/texlive/2026basic`, binaries in `/Library/TeX/texbin`).
- `latexmk` is **NOT installed** and its absence is fine — `build.sh` does the 2-pass LuaLaTeX build directly. If you want `latexmk -pvc` (watch/continuous preview), it needs `sudo tlmgr install latexmk` (root, can't be done in user-mode cleanly). Don't assume it exists.
- Always build via `./build.sh <file.tex>`; it sets `TEXINPUTS=./cls//:` so `cls/` is found. A bare `lualatex notes/x.tex` will fail to find `mlnotes.cls`.

## Installing TeX packages (no sudo)
BasicTeX is minimal; many packages are absent. Install into the user tree without root:
```bash
tlmgr --usermode install <pkg>      # lands in ~/Library/texmf
```
`tlmgr init-usertree` was already run. Already added this way: `tcolorbox pgfplots cleveref enumitem environ trimspaces pdfcol tikzfill`. Verify a package with `kpsewhich <file>.sty` (reliable); do **not** trust `tlmgr info --only-installed` — it returns success even for uninstalled packages.

## Gotchas
- `nonstopmode` produces a PDF even when there are errors. After every build, grep the log for `^!` / `Fatal` (build.sh does this). A PDF existing ≠ a clean build.
- cleveref must be told the tcolorbox theorem counters explicitly (`\crefname{tcb@cnt@theorem}{...}{...}` in `mlnotes.cls`); the `crefname=` option on `\newtcbtheorem` did not register.
- `tcolorbox[most]` has a dependency chain (environ → tikzfill → pdfcol …); if a new tcolorbox library errors with a missing `.sty`, user-mode install it.
- Code: use `listings` (pure LaTeX, Overleaf-safe). Do **not** switch to `minted` — it needs `--shell-escape` + Pygments and breaks the no-shell-escape portability guarantee.

## Conventions
- **Notation is single-source.** All math macros live in `cls/notation.sty`. Never hardcode `\mathbf{x}` in a notes file — use `\vv{x}` etc. so a convention change propagates everywhere.
- Reusable figures go in `cls/illustrations.sty`; content-specific figures stay inline in the notes file.
- Keep notes/psets/tests as separate `.tex` files under their dirs; all share `\documentclass{mlnotes}`.

## Google Drive access
Use **`gog`**, not any Drive MCP (the `gdrive` MCP server was uninstalled — it was bad). List/fetch needs `-a harrisonqian0@gmail.com` (two accounts are authed, so the account must be explicit):
```bash
gog drive ls --parent <folderID> -a harrisonqian0@gmail.com -p
gog drive download <fileID> -a harrisonqian0@gmail.com
```
Cathy's reference worksheets = folder `1BuUFgfDpgZ5NpzSdw3CYgfHVlqIH8e4B`, downloaded to `refs/cathy-prob-worksheets/` (Days 0–36, missing 10/35). **`ADV_PROB.md`** is the distilled style spec (read it before building worksheets) — austere serif Blitzstein-style problem sheets; our ML *notes* deliberately depart from it (boxes + illustrations), worksheets later should mirror it.
