Class {
	#name : 'OCRStyleContributorTest',
	#superclass : 'TestCase',
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'helpers' }
OCRStyleContributorTest >> fontSizeOf: aStyleName [
	"The size of the font the style named aStyleName gives a label."

	| style label |
	style := OCRStyleContributor new styleSheetContribution flattenClasses detect: [ :each | each name = aStyleName ].
	label := LabelMorph new.
	style applyTo: label.
	^ label font pointSize
]

{ #category : 'tests' }
OCRStyleContributorTest >> testTheWhyOfTheGuideIsBetweenALabelAndTheTitleAboveIt [
	"The why of a topic or of a change is the main explanation: it reads larger than a plain label, but stays smaller than the topic or change name above it."

	| whySize |
	whySize := self fontSizeOf: 'ocrNote'.
	self assert: whySize > StandardFonts defaultFont pointSize.
	self assert: whySize < (self fontSizeOf: 'ocrPageTitle')
]
