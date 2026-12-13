import QtQuick
import JASP.Module

Description
{
	name		: "jaspBayesianTests"
	title		: qsTr("Bayesian Tests")
	description	: qsTr("Bayesian counterparts of the classical tests for means, proportions, rates, variances and correlations")
	version		: "0.1.0"
	author		: "Leo Liu, Sebas LAST_NAME"
	maintainer	: "Leo Liu <z.liu4@uva.nl>"
	website		: "https://jasp-stats.org"
	license		: "GPL (>= 2)"
	icon        : "ribbon-bayesian-tests.svg" // Located in /inst/icons/
	preloadData: true
	requiresData: true
	hasWrappers: true

	GroupTitle
	{
		title:	qsTr("Means")
		icon:	"param-mu-grey.svg"
	}

	Analysis
	{
		title:		qsTr("One Mean")
		menu:		qsTr("One Mean")
		func:		"oneSampleTestsBayesian"
		qml:		"oneSampleTestsBayesian.qml"
		requiresData:	true
	}

	Analysis
	{
		title:		qsTr("Two Independent Means")
		menu:		qsTr("Two Independent Means")
		func:		"independentSamplesTestsBayesian"
		qml:		"independentSamplesTestsBayesian.qml"
		requiresData:	true
	}

	Analysis
	{
		title:		qsTr("Two Dependent Means")
		menu:		qsTr("Two Dependent Means")
		func:		"pairedSamplesTestsBayesian"
		qml:		"pairedSamplesTestsBayesian.qml"
		requiresData:	true
	}

	Separator{}

	GroupTitle
	{
		title:	qsTr("Proportions")
		icon:	"param-pi-grey.svg"
	}

	Analysis
	{
		title:		qsTr("One Proportion")
		menu:		qsTr("One Proportion")
		func:		"singleProportionBayesian"
		qml:		"singleProportionBayesian.qml"
		requiresData:	true
	}

	Analysis
	{
		title:		qsTr("Two Proportions")
		menu:		qsTr("Two Proportions")
		func:		"twoProportionsBayesian"
		qml:		"twoProportionsBayesian.qml"
		requiresData:	true
	}

	Analysis
	{
		title:		qsTr("> 2 Proportions")
		menu:		qsTr("> 2 Proportions")
		func:		"multipleProportionsBayesian"
		qml:		"multipleProportionsBayesian.qml"
		requiresData:	true
	}

	Separator{}

	GroupTitle
	{
		title:	qsTr("Rates")
		icon:	"param-lambda-grey.svg"
	}

	Analysis
	{
		title:		qsTr("One Rate")
		menu:		qsTr("One Rate")
		func:		"oneSamplePoissonRateBayesian"
		qml:		"oneSamplePoissonRateBayesian.qml"
		requiresData:	false
	}

	Analysis
	{
		title:		qsTr("Two Rates")
		menu:		qsTr("Two Rates")
		func:		"twoSamplePoissonRateBayesian"
		qml:		"twoSamplePoissonRateBayesian.qml"
		requiresData:	false
	}

	Separator{}

	GroupTitle
	{
		title:	qsTr("Variances")
		icon:	"param-sigma2-grey.svg"
	}

	Analysis
	{
		title:		qsTr("One Variance")
		menu:		qsTr("One Variance")
		func:		"singleVarianceBayesian"
		qml:		"singleVarianceBayesian.qml"
		requiresData:	false
	}

	Analysis
	{
		title:		qsTr("Multiple Variances")
		menu:		qsTr("Multiple Variances")
		func:		"multipleVariancesBayesian"
		qml:		"multipleVariancesBayesian.qml"
		requiresData:	false
	}

	Separator{}

	GroupTitle
	{
		title:	qsTr("Correlations")
		icon:	"param-rho-grey.svg"
	}

	Analysis
	{
		title:		qsTr("One Correlation")
		menu:		qsTr("One Correlation")
		func:		"oneCorrelationBayesian"
		qml:		"oneCorrelationBayesian.qml"
		requiresData:	true
	}

	Analysis
	{
		title:		qsTr("Two Correlations")
		menu:		qsTr("Two Correlations")
		func:		"twoCorrelationsBayesian"
		qml:		"twoCorrelationsBayesian.qml"
		requiresData:	true
	}

	Analysis
	{
		title:		qsTr("> 2 Correlations")
		menu:		qsTr("> 2 Correlations")
		func:		"multipleCorrelationsBayesian"
		qml:		"multipleCorrelationsBayesian.qml"
		requiresData:	true
	}
}
