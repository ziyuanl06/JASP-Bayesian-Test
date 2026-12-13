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

## Roadmap: suggested tasks

Small steps, in order. Each step has a clear "done". Don't look further ahead than the current stage.

### ✅ Already done
- Module skeleton: ribbon with all 5 groups and 13 analyses, icons, stub forms and R functions.
- The three Means analyses wrap the existing JASP Bayesian t-tests.
- Issues for every analysis and a project board.

### Stage 1 — Get comfortable (week 1)
| Task | Who | Done when |
|---|---|---|
| Commit and push the current setup | Leo | `master` on GitHub matches your local repo |
| Invite Sebas; Sebas follows *Development setup* below | Leo + Sebas | **Bayesian Tests** shows up in Sebas's JASP |
| Open **One Mean** in JASP, run it on a JASP example dataset, tick every option once | both | You can explain what each output table/plot shows |
| Read Wagenmakers et al. (2018) Part I; discuss together (1 hour) | both | You can explain in your own words what a Bayes factor and a prior are |

### Stage 2 — Finish the Means (weeks 2–3) · issues #1–#3
| Task | Who | Done when |
|---|---|---|
| Install jaspTools; write `tests/testthat/test-oneSampleTestsBayesian.R` with one table test | Leo | `jaspTools::testAnalysis("oneSampleTestsBayesian")` passes |
| Copy that test for the two other Means analyses | Sebas | All three test files pass |
| Reproduce one Means Bayes factor in plain R with `BayesFactor::ttestBF()` | Sebas | Same number as JASP (first "independent check") |
| Merge via pull request, reviewed by the other person | both | #1–#3 closed, README status 🟢 |

### Stage 3 — The easy wrappers (weeks 3–5) · issues #4, #11, #6
| Task | Who | Done when |
|---|---|---|
| **#4 One Proportion**: find jaspFrequencies' Bayesian binomial function, wrap it like the Means | Sebas | Works in JASP + one test |
| **#11 One Correlation**: same with jaspRegression's Bayesian correlation | Leo | Works in JASP + one test |
| **#6 > 2 Proportions**: check if the jaspFrequencies Bayesian multinomial analysis fits; write the answer in the issue | Sebas | Decision written in #6 |

### Stage 4 — Agree on the shared design (in parallel with Stage 3) · issue #14
| Task | Who | Done when |
|---|---|---|
| List the options/outputs the existing JASP Bayesian analyses share (BF10/BF01, prior plot, robustness plot, …) | Leo | Checklist in #14 |
| Meeting with supervisor (and, if possible, the JASP team) about methods for #5, #7–#10, #12, #13 | Leo | One chosen method/paper per issue, written in the issue |

### Stage 5 — The first new analysis together: One Rate (#7)
| Task | Who | Done when |
|---|---|---|
| Write the model (Poisson + Gamma prior) and Bayes factor on paper | both | Formulas in #7 |
| 10-line R script that computes the BF and posterior for a toy example | Sebas | Numbers match a hand calculation |
| QML form, R analysis, tests | both | #7 closed |

One Rate becomes the template for every other new analysis.

### Stage 6 — The rest, one issue at a time
Suggested order: #8 Two Rates → #9 One Variance → #10 Multiple Variances → #5 Two Proportions → #12 / #13 Correlations.

### Weekly rhythm
- **30 min sync**: what got done, what's blocked, pick the next task from the board.
- **One paper per week** for the issue you're about to start (see *References*).
- **Update** the project board and the *Code status* column as you go.

## References

Suggested starting points, per analysis. Read the general ones first; read the group-specific ones when starting the corresponding issue.

### General background
- Wagenmakers, E.-J., et al. (2018). Bayesian inference for psychology. **Part I**: Theoretical advantages and practical ramifications; **Part II**: Example applications with JASP. *Psychonomic Bulletin & Review, 25*, 35–57 and 58–76.
- van Doorn, J., et al. (2021). The JASP guidelines for conducting and reporting a Bayesian analysis. *Psychonomic Bulletin & Review, 28*, 813–826. *(What the output of each analysis should contain.)*
- Lee, M. D., & Wagenmakers, E.-J. (2013). *Bayesian Cognitive Modeling: A Practical Course.* Cambridge University Press. *(Binomial models, priors, Savage–Dickey.)*
- Wagenmakers, E.-J., Lodewyckx, T., Kuriyal, H., & Grasman, R. (2010). Bayesian hypothesis testing for psychologists: A tutorial on the Savage–Dickey method. *Cognitive Psychology, 60*, 158–189.
- Kass, R. E., & Raftery, A. E. (1995). Bayes factors. *Journal of the American Statistical Association, 90*, 773–795.

### Means — One Mean, Two Independent Means, Two Dependent Means
- Rouder, J. N., Speckman, P. L., Sun, D., Morey, R. D., & Iverson, G. (2009). Bayesian t tests for accepting and rejecting the null hypothesis. *Psychonomic Bulletin & Review, 16*, 225–237.
- Gronau, Q. F., Ly, A., & Wagenmakers, E.-J. (2020). Informed Bayesian t-tests. *The American Statistician, 74*, 137–143.
- Code: [jaspTTests](https://github.com/jasp-stats/jaspTTests) (what we wrap); R package `BayesFactor` (`ttestBF()`) for independent checks.

### Proportions
- **One Proportion:** Lee & Wagenmakers (2013), binomial chapters (beta prior on θ). Code: Bayesian Binomial Test in [jaspFrequencies](https://github.com/jasp-stats/jaspFrequencies).
- **Two Proportions:** Gronau, Q. F., Raj K. N., A., & Wagenmakers, E.-J. (2021). Informed Bayesian inference for the A/B test. *Journal of Statistical Software, 100*(17). [doi:10.18637/jss.v100.i17](https://doi.org/10.18637/jss.v100.i17) — R package `abtest` (based on Kass & Vaidyanathan, 1992).
- **Two / > 2 Proportions:** Jamil, T., Ly, A., Morey, R. D., Love, J., Marsman, M., & Wagenmakers, E.-J. (2017). Default "Gunel and Dickey" Bayes factors for contingency tables. *Behavior Research Methods, 49*, 638–652. [doi:10.3758/s13428-016-0739-8](https://doi.org/10.3758/s13428-016-0739-8) — `BayesFactor::contingencyTableBF()`.
- **> 2 Proportions (ordered hypotheses):** Sarafoglou, A., Haaf, J. M., Ly, A., Gronau, Q. F., Wagenmakers, E.-J., & Marsman, M. (2023). Evaluating multinomial order restrictions with bridge sampling. *Psychological Methods, 28*, 322–338. [doi:10.1037/met0000411](https://doi.org/10.1037/met0000411) — R package `multibridge`.

### Rates
- **One Rate:** Gelman, A., et al. (2013). *Bayesian Data Analysis* (3rd ed.), ch. 2 — Poisson model with conjugate Gamma prior.
- **Two Rates:** Ly, A. (2017). *Mathematical and Statistical Foundations of Bayesian Hypothesis Tests* (PhD thesis, University of Amsterdam), chapter "A limit-consistent Bayes factor for testing the equality of two Poisson rates" (also discusses Jeffreys's Bayes factor for this problem). [ir.cwi.nl/pub/27435](https://ir.cwi.nl/pub/27435/Thesis_A_Ly)

### Variances
- **One Variance and Multiple Variances:** Dablander, F., van den Bergh, D., Wagenmakers, E.-J., & Ly, A. (2024). Default Bayes factors for testing the (in)equality of several population variances. *Bayesian Analysis, 19*, 699–723. [doi:10.1214/23-BA1369](https://doi.org/10.1214/23-BA1369) — covers both the one-variance test value and k-group (in)equality; R package `bfvartest`.
- Alternative: Böing-Messing, F., & Mulder, J. (2018). Automatic Bayes factors for testing equality- and inequality-constrained hypotheses on variances. *Psychometrika, 83*, 586–617.

### Correlations
- **One Correlation:** Ly, A., Verhagen, J., & Wagenmakers, E.-J. (2016). Harold Jeffreys's default Bayes factor hypothesis tests: Explanation, extension, and application in psychology. *Journal of Mathematical Psychology, 72*, 19–32.
- Ly, A., Marsman, M., & Wagenmakers, E.-J. (2018). Analytic posteriors for Pearson's correlation coefficient. *Statistica Neerlandica, 72*, 4–13.
- van Doorn, J., Ly, A., Marsman, M., & Wagenmakers, E.-J. (2018). Bayesian inference for Kendall's rank correlation coefficient. *The American Statistician, 72*, 303–308. *(Rank-based option.)*
- Code: Bayesian Correlation in [jaspRegression](https://github.com/jasp-stats/jaspRegression).
- **Two / > 2 Correlations:** Mulder, J. (2016). Bayes factors for testing order-constrained hypotheses on correlations. *Journal of Mathematical Psychology, 72*, 104–115.
- Mulder, J., & Gelissen, J. P. T. M. (2023). Bayes factor testing of equality and order constraints on measures of association in social research. *Journal of Applied Statistics, 50*, 315–351. [doi:10.1080/02664763.2021.1992360](https://doi.org/10.1080/02664763.2021.1992360)
- Mulder, J., et al. (2021). BFpack: Flexible Bayes factor testing of scientific theories in R. *Journal of Statistical Software, 100*(18). [doi:10.18637/jss.v100.i18](https://doi.org/10.18637/jss.v100.i18) — R package `BFpack`, also available in JASP as the BFpack module (also relevant for variances).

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
