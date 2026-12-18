Class {
	#name : 'OCRPullRequestPresenterTest',
	#superclass : 'TestCase',
	#instVars : [
		'presenter'
	],
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'running' }
OCRPullRequestPresenterTest >> setUp [

	super setUp.
	presenter := OCRPullRequestPresenter new
]

{ #category : 'tests' }
OCRPullRequestPresenterTest >> testAPreviewMicrodownCannotRenderSaysWhy [

	presenter := OCRPullRequestPresenterStub new.

	presenter showPullRequest: (OCRPullRequest title: 'Parse lazily' body: '# Goal').

	self
		assert: presenter shownPreview
		equals: 'Could not render with Microdown (Error: Cannot render): the Write tab shows the source.'
]

{ #category : 'tests' }
OCRPullRequestPresenterTest >> testTheBodyHasAWriteAndAPreviewTab [

	self assert: presenter tabTitles equals: #( 'Write' 'Preview' )
]

{ #category : 'tests' }
OCRPullRequestPresenterTest >> testThePreviewFollowsTheBody [

	presenter showPullRequest: (OCRPullRequest title: 'Parse lazily' body: '# Goal').
	presenter showPullRequest: (OCRPullRequest title: 'Parse lazily' body: '# Problem').

	self assert: (presenter shownPreview includesSubstring: 'Problem')
]

{ #category : 'tests' }
OCRPullRequestPresenterTest >> testThePreviewIsShownFirst [
	"The agent drafted the pull request: the reviewer reads it first, and edits it only when needed."

	self assert: presenter selectedTabTitle equals: 'Preview'
]

{ #category : 'tests' }
OCRPullRequestPresenterTest >> testThePreviewRendersTheMarkdownOfTheBody [

	presenter showPullRequest: (OCRPullRequest title: 'Parse lazily' body: '# Goal').

	self assert: (presenter shownPreview includesSubstring: 'Goal').
	self deny: (presenter shownPreview includesSubstring: '#')
]
