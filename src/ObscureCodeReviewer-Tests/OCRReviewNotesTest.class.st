"
I test what the guide says about a single change: why it was made and where its code was moved from.
"
Class {
	#name : 'OCRReviewNotesTest',
	#superclass : 'OCRTestCase',
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'tests' }
OCRReviewNotesTest >> testNoNotesWithoutWhyOrMove [

	| change review |
	change := self methodChange: #a class: 'A'.
	review := self reviewWith: { change } guide: '# Topic
- A>>#a'.

	self assert: (review notesAbout: change) equals: ''
]

{ #category : 'tests' }
OCRReviewNotesTest >> testNotesSayWhy [

	| change review |
	change := self methodChange: #a class: 'A'.
	review := self reviewWith: { change } guide: '# Topic
- A>>#a keeps the order'.

	self assert: (review notesAbout: change) equals: 'Why: keeps the order'
]
