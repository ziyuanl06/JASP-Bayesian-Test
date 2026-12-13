oneSampleTestsBayesianInternal <- function(jaspResults, dataset, options, ...) {
  return(jaspTTests::TTestBayesianOneSampleInternal(jaspResults, dataset, options, ...))
}

indepSampleTestsBayesianInternal <- function(jaspResults, dataset, options, ...) {
  return(jaspTTests::TTestBayesianIndependentSamplesInternal(jaspResults, dataset, options, ...))
}

depSampleTestsBayesianInternal <- function(jaspResults, dataset, options, ...) {
  return(jaspTTests::TTestBayesianPairedSamplesInternal(jaspResults, dataset, options, ...))
}
