# Developer documentation

Design notes and decisions for jaspBayesianTests. The [README](../README.md) gives the overview; the [issues](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues) track tasks. This folder records **what we decided and why**.

Changes to these documents go through pull requests, like code.

## Analyses
One file per analysis, created when work on it starts. Use the [template](analyses/_template.md).

| Analysis | Notes |
|---|---|
| Two Proportions | [analyses/two-proportions.md](analyses/two-proportions.md) |

## Design
Topics that affect several analyses.

- [Data formats](design/data-formats.md): input layouts for count data and how the form lets users choose one.

## Decisions
Short records: context → decision → consequences. One folder per analysis, numbered within that folder (never renumbered). Decisions that affect several analyses go in `general/`.

| Analysis | Decisions |
|---|---|
| Two Proportions | [0001 Wrap the engine, not the form](decisions/two-proportions/0001-wrap-the-engine-not-the-form.md) |
| General | *(none yet)* |
