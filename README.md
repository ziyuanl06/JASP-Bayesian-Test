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
| | Two Proportions | Do two groups have the same success proportion? | Wrap jaspFrequencies' Bayesian A/B test | ⚪ Not started | [#5](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/5) |
| | > 2 Proportions | Do several groups have the same success proportion? | Wrap jaspFrequencies' Informed Bayesian Multi-Binomial test (or Bayesian contingency tables), whichever fits | ⚪ Not started | [#6](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/6) |
| Rates (λ) | One Rate | Does an event rate (Poisson count per time unit) equal a test value? | New: Poisson model with Gamma prior | ⚪ Not started | [#7](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/7) |
| | Two Rates | Do two groups have the same event rate? | New: Gamma priors on both rates, or a prior on the rate ratio | ⚪ Not started | [#8](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/8) |
| Variances (σ²) | One Variance | Does a population variance equal a test value? | New: conjugate (inverse-gamma) prior on σ² | ⚪ Not started | [#9](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/9) |
| | Multiple Variances | Do several groups have the same variance? | New: default Bayes factors for (in)equality of variances (Dablander et al.) | ⚪ Not started | [#10](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/10) |
| Correlations (ρ) | One Correlation | Does a correlation equal a test value (usually 0)? | Wrap jaspRegression's Bayesian correlation, if it fits | ⚪ Not started | [#11](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/11) |
| | Two Correlations | Are two correlations equal? | New: method to decide with supervisor / JASP team | ⚪ Not started | [#12](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/12) |
| | > 2 Correlations | Are several correlations equal? | New: method to decide with supervisor / JASP team | ⚪ Not started | [#13](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues/13) |

**Code status:** ⚪ Not started · 🟠 In progress · 🟡 Wrapped / implemented, not yet tested · 🟢 Tested and merged

Progress is tracked in the [issues](https://github.com/ziyuanl06/JASP-Bayesian-Test/issues) and on the [project board](https://github.com/users/ziyuanl06/projects/1).
Design notes and decisions are in the [developer documentation](docs/README.md).

## Roadmap

Analyses ranked from easiest to hardest:

1. One Mean (#1)
2. Two Independent Means (#2)
3. Two Dependent Means (#3)
4. One Proportion (#4)
5. One Correlation (#11)
6. Two Proportions (#5)
7. More than 2 Proportions (#6)
8. One Rate (#7)
9. One Variance (#9)
10. Two Rates (#8)
11. Multiple Variances (#10)
12. Two Correlations (#12)
13. More than 2 Correlations (#13)

Shared Bayesian conventions (#14) come before step 8.

## Examples

What a user might ask, what data they bring, and what the analysis could show. Every analysis shares a basic output — a **Bayes factor table**, the **posterior estimate with a credible interval**, and a **prior/posterior plot** — listed below together with what is specific to each.
For 1–7 this is what the existing JASP analyses show; for 8–13 it is a suggestion, and depends on the method chosen.

**1. One Mean**
- *Question:* Is the average IQ of our students different from 100?
- *Data:* one continuous column, e.g. `IQ`. User sets the test value (100), the alternative (≠ / > / <) and the prior width.
- *Output:* BF₁₀; posterior of effect size δ with credible interval; prior/posterior, robustness and sequential plots; descriptives (N, mean, SD).

**2. Two Independent Means**
- *Question:* Do students who sleep 8+ hours score higher on the exam?
- *Data:* continuous `score` + grouping column with 2 levels.
- *Output:* as One Mean, δ = standardized group difference; descriptives and raincloud plot per group.

**3. Two Dependent Means**
- *Question:* Did anxiety drop after a 6-week therapy?
- *Data:* two continuous columns from the same people: `anxietyBefore`, `anxietyAfter`.
- *Output:* as One Mean, on the paired differences; raincloud plot of the differences.

**4. One Proportion**
- *Question:* Is this coin fair? Do more than 50% of voters support the policy?
- *Data:* one categorical column (yes/no) or counts, e.g. 62 heads in 100 flips. User sets the test value (0.5) and the Beta prior.
- *Output:* BF₁₀; posterior of θ with credible interval; prior/posterior and sequential plots.

**5. One Correlation**
- *Question:* Is hours of study related to exam score?
- *Data:* two continuous columns.
- *Output:* r (Pearson; optionally Kendall's τ / Spearman); BF₁₀ for ρ ≠ 0; posterior of ρ with credible interval; scatter plot; prior/posterior and robustness plots.

**6. Two Proportions**
- *Question:* Does website design B get more sign-ups than design A? (A/B test)
- *Data:* group (A/B) + outcome (yes/no), or counts, e.g. A: 120/1000, B: 150/1000.
- *Output:* BF for "no difference" vs "B better" vs "A better"; posterior of the difference / log odds ratio; descriptives per group.

**7. More than 2 Proportions**
- *Question:* Do pass rates differ between four schools?
- *Data:* grouping column + success column (yes/no), or successes and totals per group.
- *Output:* BF for "all proportions equal" vs "not all equal" (optionally ordered, e.g. A > B > C); posterior of each proportion; descriptives table and plot.

**8. One Rate**
- *Question:* We expect 3 complaints per day — are we getting more?
- *Data:* a count column, or a summary (45 complaints in 10 days). User sets the test rate and the Gamma prior.
- *Output:* BF₁₀; posterior of λ with credible interval; prior/posterior plot.

**9. One Variance**
- *Question:* A machine should fill bottles with SD ≤ 2 ml — is it more variable?
- *Data:* one continuous column, or a summary (sample variance and N). User sets the test value and alternative.
- *Output:* BF₁₀; posterior of σ² and σ with credible intervals; prior/posterior plot; normality check (Q-Q plot).

**10. Two Rates**
- *Question:* Does the night shift have more accidents per 1000 hours than the day shift?
- *Data:* counts and exposure per group, e.g. night: 18 in 5000 h, day: 10 in 6000 h.
- *Output:* BF for equal rates; posterior of the rate ratio with credible interval.

**11. Multiple Variances**
- *Question:* Are scores equally spread out under three teaching methods? (also: checking the equal-variance assumption before an ANOVA)
- *Data:* continuous column + grouping column with k levels, or SD and N per group.
- *Output:* BF for "all variances equal" vs "not equal" (optionally ordered); posterior of each SD; descriptives per group.

**12. Two Correlations**
- *Question:* Is the link between stress and sleep stronger in students than in workers?
- *Data:* two continuous columns + 2-level grouping column, or r and N per group.
- *Output:* r per group; BF for ρ₁ = ρ₂; posterior of ρ₁ − ρ₂; scatter plot per group.

**13. More than 2 Correlations**
- *Question:* Is the relationship between income and happiness the same in five countries?
- *Data:* two continuous columns + grouping column with k levels, or r and N per group.
- *Output:* BF for "all correlations equal" vs "not all equal" (optionally ordered); posterior of each ρ; plot of the group correlations with intervals.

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

- Record design reasoning and decisions in [`docs/`](docs/README.md); start a new analysis note from the [template](docs/analyses/_template/README.md).
- One branch and one pull request per issue; `master` only changes through reviewed pull requests.
- Reference the issue in the pull request (`Closes #7`) and add a line to `NEWS.md`.
- Analyses that reuse an existing JASP analysis call its exported `...Internal` function and copy its form from the installed package version, so form and R code stay in sync.

## Use of AI coding agents

AI coding agents may be used in this project, but only up to an agreed level. The goal is that we understand, and can verify, every analysis we ship — and that writing the statistical code stays part of the learning.

From least to most agent involvement:

| Level | What the agent does | What we do | Good for |
|---|---|---|---|
| **0. None** | Nothing (at most explains concepts) | Write everything | The statistical core while learning: models, priors, Bayes factors |
| **1. Chores** | Git, builds, configuration, renaming, installing, issues | Decide what to do and check the result | Setup and maintenance |
| **2. Skeletons with TODOs** | Creates files, function signatures and empty forms with `# TODO` comments | Fill in all the logic | Starting a new analysis |
| **3. Filling in blanks** | Fills a specific, small gap we point to (e.g. a helper, or a test following an existing pattern) | Write the design; review every line | Repetitive code next to code we understand |
| **4. Block implementation** | Implements one well-defined block (e.g. one table or one plot) from a written spec | Write the spec; check the output independently | Larger pieces once the method is understood |
| **✗ Not allowed** | Implementing a whole analysis or the whole module; choosing methods or priors | — | — |

Where agents are **recommended** (little to learn, lots of time to lose):

- **Plot styling**: ggplot / jaspGraphs details such as axes, breaks, labels, colours, legends, sizes. We decide *what* is plotted and check that the values are right; the agent handles how it looks.
- **QML layout**: arranging controls, labels, sections and tooltips in a form whose options we already defined.
- **Boilerplate**: wrapping strings for translation (`gettext()`, `qsTr()`), table column setup, repeated option handling.
- **Help files and documentation** formatting.
- **Chores**: git, builds, CI and dependency problems.

Rules:

- **The person who opens a pull request is responsible for every line in it**, whoever or whatever wrote it.
- **State the level in the pull request description**, e.g. "Level 2: skeleton by agent, logic by hand".
- **Statistical results are always checked independently** — by hand calculation or another package — never only by the agent.

## License

GPL (>= 2)
