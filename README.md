# jaspBayesianTests

A [JASP](https://jasp-stats.org) module with Bayesian hypothesis tests, organised by parameter.
It is the Bayesian counterpart of [jaspClassicalTests](https://github.com/jasp-stats/jaspClassicalTests): the same analyses, grouped the same way, reporting Bayes factors and posterior estimates instead of p-values.

## Analyses

| Group | Analysis | What it tests | What we do | Code status | Issue |
|---|---|---|---|---|---|
| Means (μ) | One Mean | Does a population mean equal a test value? | Wrap jaspTTests' Bayesian one-sample t-test | 🟡 Wrapped, not yet tested | [#1](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/1) |
| | Two Independent Means | Do two independent groups have the same mean? | Wrap jaspTTests' Bayesian independent-samples t-test | 🟡 Wrapped, not yet tested | [#2](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/2) |
| | Two Dependent Means | Do two paired measurements have the same mean? | Wrap jaspTTests' Bayesian paired-samples t-test | 🟡 Wrapped, not yet tested | [#3](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/3) |
| Proportions (π) | One Proportion | Does a success proportion equal a test value? | Wrap jaspFrequencies' Bayesian binomial test | ⚪ Not started | [#4](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/4) |
| | Two Proportions | Do two groups have the same success proportion? | Choose method (A/B test or contingency-table BF), then implement | ⚪ Not started | [#5](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/5) |
| | > 2 Proportions | Do several groups have the same success proportion? | Wrap jaspFrequencies' Bayesian multinomial / contingency analysis, if it fits | ⚪ Not started | [#6](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/6) |
| Rates (λ) | One Rate | Does an event rate (Poisson count per time unit) equal a test value? | New: Poisson model with Gamma prior | ⚪ Not started | [#7](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/7) |
| | Two Rates | Do two groups have the same event rate? | New: Gamma priors on both rates, or a prior on the rate ratio | ⚪ Not started | [#8](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/8) |
| Variances (σ²) | One Variance | Does a population variance equal a test value? | New: conjugate (inverse-gamma) prior on σ² | ⚪ Not started | [#9](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/9) |
| | Multiple Variances | Do several groups have the same variance? | New: default Bayes factors for (in)equality of variances (Dablander et al.) | ⚪ Not started | [#10](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/10) |
| Correlations (ρ) | One Correlation | Does a correlation equal a test value (usually 0)? | Wrap jaspRegression's Bayesian correlation, if it fits | ⚪ Not started | [#11](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/11) |
| | Two Correlations | Are two correlations equal? | New: method to decide with supervisor / JASP team | ⚪ Not started | [#12](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/12) |
| | > 2 Correlations | Are several correlations equal? | New: method to decide with supervisor / JASP team | ⚪ Not started | [#13](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/13) |

**Code status:** ⚪ Not started · 🟠 In progress · 🟡 Wrapped / implemented, not yet tested · 🟢 Tested and merged

Progress is tracked in the [issues](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues) and on the [project board](https://github.com/users/ziyuanl06/projects/1).

## Development setup

1. Clone this repository and open it in VS Code (or RStudio).
2. In R, from the repository folder, install the pinned packages:
   ```r
   renv::restore()
   ```
3. Find the project library:
   ```sh
   Rscript -e '.libPaths()[1]'
   ```
4. In JASP: *Preferences → Advanced*, enable **Developer mode** and set the **direct libpath** folder to that path.
5. Install the module into the project library with **Cmd+Shift+B** in VS Code (task *Install JASP module*), or:
   ```r
   install.packages(".", repos = NULL, type = "source")
   ```
6. Restart JASP: **Bayesian Tests** appears in the ribbon. Repeat step 5 and reload after every change.

## Structure

| Path | Contents |
|---|---|
| `inst/Description.qml` | Ribbon: groups, analyses, icons |
| `inst/qml/` | One input form per analysis (`<classicalName>Bayesian.qml`) |
| `inst/qml/jaspTTests/` | Forms copied from jaspTTests for the wrapped Means analyses |
| `R/` | Analysis functions (`<classicalName>BayesianInternal`) |
| `tests/testthat/` | Unit tests (testthat + jaspTools) |

Names mirror the classical module with a `Bayesian` suffix, e.g. classical `singleProportion` → `singleProportionBayesian`.

## Contributing

- One branch and one pull request per issue; `master` only changes through reviewed pull requests.
- Reference the issue in the pull request (`Closes #7`) and add a line to `NEWS.md`.
- Analyses that reuse an existing JASP analysis call its exported `...Internal` function and copy its form from the installed package version, so form and R code stay in sync.

## License

GPL (>= 2)
