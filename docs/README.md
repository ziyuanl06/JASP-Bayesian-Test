# Developer documentation

Design notes and decisions for jaspBayesianTests. The [README](../README.md) gives the overview; the [issues](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues) track tasks. This folder records **what we decided and why**.

Changes to these documents go through pull requests, like code.

## Analyses
One folder per analysis, created when work on it starts: a `README.md` note and a `decisions/` folder. Copy the [template](analyses/_template/README.md) to begin.

| Analysis | Folder |
|---|---|
| Two Proportions | [analyses/two-proportions/](analyses/two-proportions/README.md) |

## Design
Topics that affect several analyses. Decisions that span analyses go in [`design/decisions/`](design/decisions/).

- [Data formats](design/data-formats.md): input layouts for count data and how the form lets users choose one.

## Decisions
Decision records are short files: context → decision → consequences. They are numbered within their folder (`0001-…`, `0002-…`) and never renumbered.
