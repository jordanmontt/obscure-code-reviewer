"
I am a pull request presenter whose preview always fails to render, as Microdown does on some texts (e.g. inline code holding only a number, pillar-markup/Microdown#1114): what the reviewer sees then can be tested without depending on a Microdown bug.
"
Class {
	#name : 'OCRPullRequestPresenterStub',
	#superclass : 'OCRPullRequestPresenter',
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'rendering' }
OCRPullRequestPresenterStub >> renderedTextOf: aString [

	^ self error: 'Cannot render'
]
