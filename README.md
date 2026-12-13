# jaspBayesianTests

A [JASP](https://jasp-stats.org) module with Bayesian hypothesis tests, organised by parameter.
It is the Bayesian counterpart of [jaspClassicalTests](https://github.com/jasp-stats/jaspClassicalTests): the same analyses, grouped the same way, reporting Bayes factors and posterior estimates instead of p-values.

## Analyses

| Group | Analysis | Status |
|---|---|---|
| Means (μ) | One Mean | wraps jaspTTests |
| | Two Independent Means | wraps jaspTTests |
| | Two Dependent Means | wraps jaspTTests |
| Proportions (π) | One Proportion | planned |
| | Two Proportions | planned |
| | > 2 Proportions | planned |
| Rates (λ) | One Rate | planned |
| | Two Rates | planned |
| Variances (σ²) | One Variance | planned |
| | Multiple Variances | planned |
| Correlations (ρ) | One Correlation | planned |
| | Two Correlations | planned |
| | > 2 Correlations | planned |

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
