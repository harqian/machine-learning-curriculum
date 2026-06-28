# Advanced Probability (Cathy / Kathy) — worksheet style reference

Distilled from reading **all 35 PDFs**, every page (Days 0–36; folder is missing
10 and 35) in `refs/cathy-prob-worksheets/`. Course: **Advanced Probability** at
Nueva, instructor **Kathy** (the Drive folder spells it "cathy"; the worksheets
say Kathy). These are typeset LaTeX problem sheets, printed blank, filled in by
hand by the student (Harrison) and graded in pen. **Replicate the printed
template, not the handwriting or grader marks.**

This is the source-of-truth style spec for building our ML worksheets later. The
ML *notes* deliberately depart from it (see "Where our ML course deviates").

---

## Executive summary

A spare, talky, Blitzstein-anchored problem-set template: Computer Modern serif,
single column, a bold `Advanced Probability Day N: <Topic>` title over a `Name`
rule, bold numbered sections ending in **Challenges**, one continuous problem
number across the whole sheet, parenthetical source tags `(Blitzstein)`/`(Putnam)`
after each number, italic inline hints, **no boxes/color/figures**, and huge
blank gaps for handwritten work — all carried by a warm first-person instructor
voice.

---

## Template anatomy (rock-consistent across all 35)

- **Engine / look:** LaTeX `article`, Computer Modern **serif**, single column,
  ~1in margins, page number centered at the bottom.
- **Header:** large **bold serif title** `Advanced Probability Day N: <Topic>` +
  a right-aligned `Name ________` rule line (double rule). Continuation pages
  repeat only the `Name ___` rule. No date / course-code / instructor / section
  field (the grade is handwritten by the grader in the top corner).
- **Sections:** bold **numbered** headings (`1 Variance`, `2 Covariance`); the
  final section is almost always **`Challenges`** (Putnam / competition problems).
- **Numbering:** one **continuous arabic sequence across all sections** (it does
  not reset per section). Sub-parts lettered `(a)(b)(c)` or attached `2a/2b`
  (style drifts between sheets). A **Problem 0** sometimes holds a warmup or a
  class-logistics line ("Remind me to ask for math-circle volunteers").
- **Attribution:** source tag in parentheses right after the number —
  `(Blitzstein)`, `(Putnam)`, `(Ross)`, `(Pitman)`, `(Po-Shen Loh)`, `(Zhang)`…
  The course is anchored to **Blitzstein's _Introduction to Probability_**.
- **Hints:** inline italic parentheticals `(Hint: ...)`; a few sheets add a
  dedicated `Hints` section keyed by problem number. No hint boxes.
- **No point values, no difficulty stars.** Difficulty is signaled structurally
  by the trailing Challenges section.
- **Whitespace:** very generous blank space under each problem for handwritten
  work — often a half or full blank page, sized to the calculation ("leaving lots
  of space since this is a long calculation, at least as Kathy does it").
- **Voice (the signature):** warm, conversational, first person; Kathy refers to
  herself in the third person ("Kathy will do this at the board"); jokes,
  meta-asides, `Takeaway:` lines, "No AI!" notes, casual hint psychology
  ("I'm sure your finely honed teacher-psychology skills tell you where this is
  going"), distribution-name editorializing ("negative binomial … an awful name").

---

## Notation conventions

- Random variables = **capital italic** (`X, Y`); values/indices lowercase
  (`x, k, n`).
- Distributions written `X ~ Dist(params)`: `FS, Geom, Bin, Bern, NBin, Pois,
  Unif, Expo, Gamma, Beta, N(μ,σ²)`. Normals specified by **mean & variance**.
- **Expectation / variance use PARENTHESES, never brackets:** `E(X)`, `Var(X)`,
  `Cov(X,Y)`, `Corr(X,Y)`, MGF `M(t)=E(e^{tX})`. PDFs `f_X(x)`, `f_{XY}(x,y)`,
  conditional `f_{Y|X}(y|x)`; CDF capital `F`; support `supp(X)`.
- **No vectors, bold, arrows, hats, or matrices anywhere** — pure scalar
  (discrete then continuous) probability, no linear algebra.
- **No notation key/legend** on any sheet. Conventions are introduced inline at
  first use, explicitly "consistent with Blitzstein's textbook."

---

## Austerity

- **No boxes, no shaded regions, no theorem/definition environments, no color.**
  Definitions are inline italic term + a centered display equation. Pure
  black-on-white (all color in the scans is grader ink).
- **Essentially zero printed figures or tables.** Probability trees, Venn
  diagrams, plots, PMF/joint tables are all **hand-drawn by the student** in the
  whitespace; occasionally a blank scaffold is printed (a 2×2 table outline, a
  labeled empty Venn). Plotting is sometimes outsourced ("graph it in Desmos").

---

## Course arc (Day → topic)

| Day | Topic |
|----|-------|
| 0 | Counting |
| 1 | Counting and the Naive Definition of Probability |
| 2 | More Counting and Naive Probability Calculations |
| 3 | The Birthday Problem and Inclusion–Exclusion |
| 4 | Independence and the Formal Definition of Probability |
| 5 | Conditional Probability (joint / marginal / conditional, LOTP) |
| 6 | Conditioning on Evidence (Bayes-flavored) |
| 7 | Updating Priors, Bayes' Theorem, Disease Testing, Monty Hall |
| 8 | First-Step Analysis & Recursive Thinking *(partial scan)* |
| 9 | Gambler's Ruin, Difference Equations & Recursive Thinking |
| 10 | *(missing from folder)* |
| 11 | Binomial / first-success / CDF review *(handwritten only, no template)* |
| 12 | Series, First-Success Random Variables, and Expected Value |
| 13 | Bernoulli Sequence Challenge |
| 14 | Linearity of Expectation |
| 15 | Poisson Distribution |
| 16 | LOTUS and Variance |
| 17 | Existence Proofs with Expectation (probabilistic method) |
| 18 | Wrapping Up Discrete RVs; Sample vs Population Variance |
| 19 | Introducing Continuous RVs (CDF/PDF; Logistic, Cauchy, Uniform) |
| 20 | Normal Distribution, Location & Scale |
| 21 | More Problems about the Uniform and Normal Distributions |
| 22 | Exponential Distribution and Memorylessness |
| 23 | Exponential Distribution and Poisson Processes |
| 24 | Joint and Marginal Distributions |
| 25 | More Joint and Marginal Distributions |
| 26 | Covariance |
| 27 | Variance of Hypergeometric, Correlation |
| 28 | Tail Probability Challenge *(not required)* |
| 29 | Transformations and Convolutions |
| 30 | Laplace Rule of Succession, Beta Distributions |
| 31 | Moment Generating Functions |
| 32 | Gamma Distributions *(printed "Day 31" typo, hand-corrected)* |
| 33 | Inequalities (Cauchy–Schwarz, Jensen, Markov, Chebyshev) |
| 34 | Law of Large Numbers & Central Limit Theorem |
| 35 | *(missing from folder)* |
| 36 | Proving the Central Limit Theorem |

---

## Where our ML course deviates from Cathy

Her course had no linear algebra, so three things Harrison wants for ML are simply
absent from her style:

1. **Notation key at top** — she has none. Ours is a justified addition (ML uses
   vectors and matrices her probability course never did).
2. **Bold vectors / hats for estimates** — entirely our addition; she is
   scalar-only, so she is **not** the source for vector notation.
3. **Boxes + "strong illustrations"** — she is deliberately austere
   black-on-white; our *notes* use colored definition/theorem/intuition boxes and
   TikZ figures (Harrison asked for "very strong illustrations").

Plus one convention to settle course-wide: **`E(X)` vs `E[X]`.** Cathy/Blitzstein
use **parentheses**; our current scaffold uses brackets. Pick one.

## Recommended split for our two document types

- **Notes** (current scaffold, `cls/mlnotes.cls`): keep rich — colored boxes +
  illustrations. Her sheets aren't lecture notes; this matches the notes goal.
- **Worksheets** (later): build a separate **austere, Cathy-style** worksheet
  class — serif, `Day N: Topic` + `Name` rule, continuous numbering, a `\source{}`
  attribution macro, italic `\hint{}`, a `Challenges` section, big `\workspace{}`
  blank gaps, and that conversational voice — but bolt on Harrison's notation key
  (ML needs it) and allow figures where they actually teach.
