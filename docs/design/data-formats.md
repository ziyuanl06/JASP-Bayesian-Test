# Data formats

Applies to: Two Proportions (#5), More than 2 Proportions (#6); likely also One Proportion (#4) and the Rates.

## The problem
Count data can be stored in several layouts. They hold the same information, but each JASP analysis expects one specific layout, and JASP cannot reshape data between them. Users who bring the "wrong" layout often get an empty output without explanation.

## The layouts
Example: death sentences by race of the victim (JASP example data set *Death Penalty*).

| Layout | Looks like | Typical origin |
|---|---|---|
| **A. One row per case** | `Group, Outcome` (674 rows) | Raw data as collected |
| **B. One row per group** | `Group, Successes, Total` (2 rows) | Summary numbers from a paper or report |
| **C. One row per time point, columns per group** | `y1, n1, y2, n2`, running totals | Online A/B experiments; sequential monitoring |
| **D. One row per cell, with a count** | `Group, Outcome, Count` (one row per combination) | Cross-tabulations; JASP's example data sets |

All four reduce to: successes and sample size per group.

## What the existing analyses accept
- **Classical Two / More than 2 Proportions** (jaspClassicalTests): A and B, chosen automatically by comparing the number of rows with the number of groups. The outcome must be a *scale* column with exactly two values (e.g. 0/1).
- **Bayesian A/B Test** (jaspFrequencies): C only; the last row is used for the result, earlier rows for the sequential plot.
- **Contingency Tables**: D (with a Counts variable) or A.

Observed problems with the classical version:
- A nominal yes/no outcome cannot be used (the box accepts scale only); converting it makes all values missing.
- Layout D is not supported; there is no counts box.
- When no usable rows remain, the output stays empty without a message.
- Automatic detection is ambiguous when there is exactly one row per group.

## Proposal
- A **"Data format" choice** at the top of the form (`RadioButtonGroup`, e.g. option `dataFormat`); the variable boxes shown depend on it:

  | Choice | Boxes |
  |---|---|
  | One row per case (A) | Grouping variable · Outcome |
  | One row per group (B) | Grouping variable · Successes · Sample size |
  | Counts per cell (D) | Grouping variable · Outcome · Counts |

- Allow a **nominal outcome** in A and D, with a choice of which level counts as success.
- One shared R function converts every layout to `level | successes | sampleSize`; each analysis continues from there.
- Clear error messages instead of empty output (e.g. "Outcome must have exactly 2 levels").
- Start with A and B (same as the classical module), then D. C only if a sequential plot over time is wanted.

Precedent: the classical One Variance analysis already switches its inputs with an `inputType` option.

## Testing
The same data in each layout must give identical results. Demo data in layouts A, B and C exist for the Death Penalty example (expected classical result: χ² = 13.16, df = 1, p = 0.0003; Bayesian A/B test with `abtest` defaults: BF₁₀ ≈ 196).

## Status
Proposal; not yet agreed.
