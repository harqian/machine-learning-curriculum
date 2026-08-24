---
date: 2026-06-29T00:44:39Z
git_commit: 703a27b07b5e7a660ec954c6fbd92c8aaa0e5b38
branch: main
topic: "Linear Algebra master worksheet + propagation plan"
tags: [latex, curriculum, linear-algebra, worksheets, figures, teaching-register]
status: complete
---

# Handoff: Linear Algebra is the finalized master worksheet; propagate the form to the other docs

## Task(s)
Building LaTeX teaching materials for a Nueva high-school ML class (Intro ML fall, Advanced ML spring). Harrison designs/builds; teacher **Matt Hesby** teaches. This session converged the **linear algebra doc into the canonical "worksheet" form** (merged teaching + practice) and iterated it heavily, section by section, with Harrison editing the `.tex` inline between turns.

- **DONE / finalized:** `notes/linear-algebra.tex` — the master template. 49 exercises = 49 answers, builds clean, 19pp.
- **PLANNED / not started:** propagate the form to `notes/single-variable-calculus.tex`, `notes/vector-calculus.tex`, `notes/matrix-calculus.tex`; convert `worksheets/linear-algebra-advanced.tex` to the merged form; delete the superseded `worksheets/linear-algebra-basic.tex` (Harrison has not explicitly confirmed deletion). `notes/other-operations.tex` + `notes/probability-statistics.tex` are **reference/appendix only** (not scheduled) per AGENTS.
- **WORKING MODE (important):** Harrison recently said **"before making changes check with me for what to change"** and **"tell me what you are going to do, one pg per."** Do NOT barrel ahead. Propose a per-item plan, get approval, then edit. He earlier revoked "auto-write" once for a structural change.

## Critical References
- `TEACHING.md` — Harrison's canonical teaching-register spec. **Read before authoring/editing any doc. Do NOT write to it unless he explicitly says so.**
- `AGENTS.md` — project scope, class structure, pedagogy, ownership, the worksheet/test plan, intuition-box spec.
- `ADV_PROB.md` — austere Cathy/Blitzstein worksheet style spec (for the separate austere worksheet class / tests).

## The form (what the LA doc establishes — replicate this)
Per concept: teach → worked example (show intermediate steps) → `\begin{intuition}` one-line "why we care" box where apt → **2 warm-ups + 1 harder problem**, each asking **exactly one thing**, each followed by `\workspace[...]` blank space → … → a final **Challenges** section → full **Answers** enumerate at the back. Lean header: `\worksheethead{}{Title}{}` shows the **title only** (course line + subtitle deliberately dropped). No filler/encouragement sentences. De-jargoned ("matrix"/"map" not "shear"/"linear"; keep "rotation"/"quarter turn"). Colored matrix examples: row 1 = `nnin` (blue), row 2 = `nnout` (now orange), result/overlap = `mthm` (purple).

Current LA section order (Harrison reordered transpose up): numbers/vectors/matrices → vectors as points → scaling → add/subtract → dot product → length/distance → **transpose** → matrix×vector → matrices as maps → a matrix is made of vectors (+tensors) → multiplying two matrices → **combinations of multiplication and addition** → identity/inverse → flipping the order (transpose/inverse) → elementwise → Challenges → Answers.

## Recent changes (this session, all in `notes/linear-algebra.tex` unless noted)
- `cls/illustrations.sty:11` — `nnout` changed `teal!55!black` → `orange!80!black` (blue/teal were too similar; now blue vs orange everywhere).
- `cls/mlnotes.cls` — `\worksheethead` now renders only the title (args 1,3 ignored, kept for call-compat); added `\workspace[..]` macro; `application` box was added then removed (use the existing `intuition` box).
- Color-coded the maps worked examples (doubling, quarter-turn).
- Expanded the "Combinations of multiplication and addition" rules (multiplying a sum / three in a row / pulling a number out) with concrete numeric both-sides-equal examples.
- Added two maps figures (doubling square→2×2; quarter-turn square→rotated, marked corner + arc); labeled the square→parallelogram figure corners with vectors; rebuilt the row∩column "overlap" figure into two panels ((1,1)=7 and (1,2)=9); fixed last "shear"→"matrix" caption.
- Fixed a 49-vs-47 then 49-vs-48 answer-key mismatch (an insert had swallowed an inverse answer); now 49=49.
- `TEACHING.md` — added one line: "each exercise should ask exactly one thing" (Harrison instructed it).
- `AGENTS.md` — added two-semester structure, Intro units (calc moved into the Iterative unit, not the front boot camp), Matt's pedagogy, two-track differentiation, ownership split, repo, worksheet/test plan.

## Learnings
- **Build/verify:** `./build.sh notes/x.tex` → `build/x.pdf`. `nonstopmode` makes a PDF even on error — `build.sh` greps the log for `^!`/Fatal. Always **Read the PDF pages** to verify (esp. figures); a clean compile ≠ correct. Verify exercise/answer parity: `grep -c '\exercise{'` vs `\item` count inside the Answers enumerate (an awk range `/section\*\{Answers\}/,/end\{enumerate\}/` then `grep -c '\item'`).
- **Figures:** all use `\begin{figure}[H]` (float pkg) and must sit snug with the text that introduces them; a figure placed a display away can drift to the next page (looks "floated" but `[H]` is honored).
- **Harrison's iteration loop:** he edits the `.tex` directly between turns — both plain-text notes AND `%` comments — and says "read it again." **Always re-read the file before editing.** Answer-key reorders/inserts are error-prone (auto-numbered enumerate; shifts cascade) — rewrite carefully and re-verify counts + spot-check alignment.
- **Register:** show-don't-tell, no filler, no avoidable jargon, one-thing-per-exercise, expand algebra steps, concrete numbers (a "2 by 3 matrix" not "m×n"), intuition box = one accessible cool fact (NOT ML-applications jargon), never em dashes.
- Notation is single-source in `cls/notation.sty` (`\vv`, `\mat`, `\T`, `\inv`, `\norm`, etc.) — never hardcode `\mathbf`.

## Artifacts
- `notes/linear-algebra.tex` — finalized master worksheet (read this first to learn the form).
- `cls/mlnotes.cls`, `cls/illustrations.sty`, `cls/notation.sty` — shared class/figures/notation.
- `AGENTS.md`, `TEACHING.md`, `ADV_PROB.md` — specs.
- `notes/{single-variable-calculus,vector-calculus,matrix-calculus,other-operations,probability-statistics,fundamentals}.tex` — other math docs (still old "notes + single inline exercises" form; NOT yet converted).
- `worksheets/linear-algebra-basic.tex` — austere basic worksheet, **superseded** by the merged notes doc (deletion pending Harrison's ok).
- `worksheets/linear-algebra-advanced.tex` — austere advanced (norms/eigen/SVD/PCA/whitening); to be converted to the merged form.
- `tests/linear-algebra-test.tex` — austere test (core + optional stretch).
- `cls/mlworksheet.cls` — austere Cathy/Blitzstein class (used by the test / separate worksheets).

## Action Items & Next Steps
1. **Check with Harrison first** on scope before editing (his explicit current mode). He may have more LA tweaks; he reviews section by section.
2. Propagate the merged-worksheet form (per "The form" above) to `single-variable-calculus`, `vector-calculus`, `matrix-calculus` — using `notes/linear-algebra.tex` as the model.
3. Convert `worksheets/linear-algebra-advanced.tex` to the merged form.
4. Delete the superseded `worksheets/linear-algebra-basic.tex` once confirmed.
5. Settle `E(X)` vs `E[X]` before the stats material (default: parentheses, Blitzstein; unconfirmed).

## Other Notes
- This IS a git repo (branch `main`), but the work has not been committed this session — commit/push only if Harrison asks.
- Build env: LuaLaTeX (BasicTeX 2026); `latexmk` is NOT installed (fine); install missing packages with `tlmgr --usermode install <pkg>` (verify with `kpsewhich`).
- Ownership split (AGENTS.md): Harrison(+agent) = all math (notes, worksheets, tests); Matt = data/libraries/programming/projects/rubrics. Don't build Matt's artifacts unasked.
- Task list for the last figure/color batch is fully completed (8/8).
