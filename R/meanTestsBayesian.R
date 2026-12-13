oneSampleTestsBayesianInternal <- function(jaspResults, dataset, options, ...) {
  return(jaspTTests::TTestBayesianOneSampleInternal(jaspResults, dataset, options, ...))
}

independentSamplesTestsBayesianInternal <- function(jaspResults, dataset, options, ...) {
  return(jaspTTests::TTestBayesianIndependentSamplesInternal(jaspResults, dataset, options, ...))
}

pairedSamplesTestsBayesianInternal <- function(jaspResults, dataset, options, ...) {
  return(jaspTTests::TTestBayesianPairedSamplesInternal(jaspResults, dataset, options, ...))
}
