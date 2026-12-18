"
I am a review window that recomputes its review without Iceberg: Refresh and Apply get the review a test gave me (nextReview:), so they can be tested in memory. I also count how many times the marks of the comments are updated, which is slow.

What the window copies (Copy name, Copy review) I keep in copiedText, instead of putting it in the clipboard of the system. What the window asks (closing with comments not copied) I keep in questions, and answer with answerToQuestions, instead of opening a dialog. The Finish review dialog is opened for real: I keep it in finishReview, so a test can click its buttons.
"
Class {
	#name : 'OCRReviewPresenterStub',
	#superclass : 'OCRReviewPresenter',
	#instVars : [
		'#nextReview',
		'#commentMarkUpdates => InitializedSlot default: 0',
		'#copiedText',
		'#answerToQuestions => InitializedSlot default: true',
		'#questions',
		'#finishReview'
	],
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'accessing' }
OCRReviewPresenterStub >> answerToQuestions: aBoolean [

	answerToQuestions := aBoolean
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> commentMarkUpdates [

	^ commentMarkUpdates
]

{ #category : 'dialogs' }
OCRReviewPresenterStub >> confirm: aString [
	"Keep aString and answer it without opening a dialog, which would block the test."

	questions add: aString.
	^ answerToQuestions
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> copiedText [

	^ copiedText
]

{ #category : 'clipboard' }
OCRReviewPresenterStub >> copyToClipboard: aString informing: aMessage [
	"Keep aString instead of putting it in the clipboard of the system, which tests leave alone."

	copiedText := aString
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> finishReview [

	^ finishReview
]

{ #category : 'initialization' }
OCRReviewPresenterStub >> initialize [

	questions := OrderedCollection new.
	super initialize
]

{ #category : 'actions' }
OCRReviewPresenterStub >> newFinishReview [
	"Keep the Finish review dialog, so a test can click its buttons once it is open."

	^ finishReview := super newFinishReview
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> nextReview: aReview [
	"The review Refresh and Apply recompute."

	nextReview := aReview
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> questions [

	^ questions
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> recomputedReview [

	^ nextReview
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> titleLabel [

	^ titleLabel
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> updateCommentMarks [

	commentMarkUpdates := commentMarkUpdates + 1.
	super updateCommentMarks
]
