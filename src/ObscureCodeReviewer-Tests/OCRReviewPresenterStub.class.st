"
I am a review window that recomputes its review without Iceberg: Refresh and Apply get the review a test gave me (nextReview:), so they can be tested in memory. I also count how many times the marks of the comments are updated, which is slow.

What the window copies (Copy name) I keep in copiedText, instead of putting it in the clipboard of the system.
"
Class {
	#name : 'OCRReviewPresenterStub',
	#superclass : 'OCRReviewPresenter',
	#instVars : [
		'#nextReview',
		'#commentMarkUpdates => InitializedSlot default: 0',
		'#copiedText'
	],
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'accessing' }
OCRReviewPresenterStub >> commentMarkUpdates [

	^ commentMarkUpdates
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> copiedText [

	^ copiedText
]

{ #category : 'clipboard' }
OCRReviewPresenterStub >> copyToClipboard: aString [
	"Keep aString instead of putting it in the clipboard of the system, which tests leave alone."

	copiedText := aString
]

{ #category : 'accessing' }
OCRReviewPresenterStub >> nextReview: aReview [
	"The review Refresh and Apply recompute."

	nextReview := aReview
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
