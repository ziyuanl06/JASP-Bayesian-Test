# Two Proportions

Issue: #5 · Classical counterpart: `twoProportions` · Ours: `twoProportionsBayesian`

## Question
Do two groups have the same success proportion? Example: were death sentences more common when the victim was white than when the victim was black?

## Classical counterpart
- Data: layouts A or B (see [data formats](../../design/data-formats.md)), detected automatically.
- Options: alternative (≠, >, <), χ² test, Fisher's exact test, confidence interval, relative risk, odds ratio, continuity correction, Vovk-Sellke MPR, descriptives table and plot.
- Output: *Test of Two Proportions* (χ², df, p) and *Effect Sizes* (difference p₁ − p₂, relative risk, odds ratio, with CIs).
- Group 1 is the first factor level.

## Bayesian method
**Bayesian A/B test** (Gronau, Raj & Wagenmakers, 2021; R package `abtest`, based on Kass & Vaidyanathan, 1992), already in JASP as jaspFrequencies' *Bayesian A/B Test*.

- Parameter: log odds ratio ψ between group 2 and group 1; normal prior on ψ (default μ = 0, σ = 1).
- Hypotheses: H₀ (ψ = 0), H₊ (ψ > 0), H₋ (ψ < 0), H₁ (ψ ≠ 0), with prior model probabilities.
- Output: Bayes factors and posterior model probabilities; prior/posterior plot (log odds ratio, p₁, p₂, difference, …); sequential plot; robustness check; descriptives.

Alternative considered: Bayesian contingency tables (Gunel–Dickey Bayes factors; Jamil et al., 2017).

## Implementation
Wrap the A/B test's **engine**, not its form — see [decision 0001](decisions/0001-wrap-the-engine-not-the-form.md):

1. Our own form: data-format choice and variable boxes, followed by the A/B test's settings copied with identical option names.
2. Our R code converts the chosen layout to one row `y1, n1, y2, n2` and calls `jaspFrequencies::.abTestMain(jaspResults, dataset, options, ready)`.

Notes:
- The sequential plot is meaningless after conversion to a single row of totals; hide it unless time-ordered data are supplied.
- Decide which group is group 1 (classical: first factor level) and show it in a footnote.

## Open questions
- Which layouts to support at first (proposal: A and B, then D).
- Keep the alternative-hypothesis wording of the classical form, or the A/B test's hypotheses?
- Which effect sizes to report alongside the log odds ratio (difference, relative risk)?

## Decisions
- [0001 Wrap the engine, not the form](decisions/0001-wrap-the-engine-not-the-form.md) (proposed)
