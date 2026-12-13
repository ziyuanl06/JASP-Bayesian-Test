# 0001 Wrap the engine, not the form

Status: proposed · Applies to: Two Proportions (#5); possibly other wrappers

## Context
For the Means we wrap whole JASP analyses: we copy their form and call their `...Internal` function. For Two Proportions the existing Bayesian analysis (jaspFrequencies' Bayesian A/B Test) expects data as one row `y1, n1, y2, n2`, a different layout from the classical Two Proportions. Copying its form would force users to reshape their data differently for the classical and the Bayesian version.

`ABTestBayesianInternal()` only checks its inputs and calls the exported `jaspFrequencies::.abTestMain(jaspResults, dataset, options, ready)`, which fits the model and builds all tables and plots. The Summary Statistics module already reuses `.abTestMain` this way.

## Decision
Use our own form for data input (with a data-format choice, see [data formats](../../../design/data-formats.md)), convert the data in R, and call `.abTestMain` for the computation and output. The A/B test's settings are copied into our form with identical option names.

## Consequences
- Users can bring the same data to the classical and Bayesian versions.
- The statistics and output remain those of the maintained JASP analysis.
- `.abTestMain` is internal by convention (leading dot) and may change: pin the jaspFrequencies version (`renv.lock`) and cover the analysis with unit tests.
- We maintain the data-input part ourselves.
