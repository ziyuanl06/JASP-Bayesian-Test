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
		title: qsTr("One Mean") // Title for window
		menu: qsTr("One Mean")  // Title for ribbon
		func: "oneSampleTestsBayesian"           // Function to be called
		qml: "oneSampleTestsBayesian.qml"               // Design input window
		requiresData: true                // Allow to run even without data
	}

	Analysis
	{
		title: qsTr("Two Independent Means") // Title for window
		menu: qsTr("Two Independent Means")  // Title for ribbon
		func: "indepSampleTestsBayesian"           // Function to be called
		qml: "indepSampleTestsBayesian.qml"               // Design input window
		requiresData: true                // Allow to run even without data
	}

	Analysis
	{
		title: qsTr("Two Dependent Means") // Title for window
		menu: qsTr("Two Dependent Means")  // Title for ribbon
		func: "depSampleTestsBayesian"           // Function to be called
		qml: "depSampleTestsBayesian.qml"               // Design input window
		requiresData: true                // Allow to run even without data
	}

}
