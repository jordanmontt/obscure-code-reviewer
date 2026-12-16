"
I test whether an OCRReview has comments that Copy review has not copied yet: what closing its window would lose.
"
Class {
	#name : 'OCRReviewCopyTest',
	#superclass : 'OCRTestCase',
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'tests' }
OCRReviewCopyTest >> testACommentChangedAfterTheCopyIsNotCopied [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') }.
	review comment: 'Rename it' on: review changes first.
	review recordCopy.

	review comment: 'Rename it to b' on: review changes first.

	self assert: review hasCommentsNotCopied
]

{ #category : 'tests' }
OCRReviewCopyTest >> testACommentIsNotCopiedUntilTheReviewIsCopied [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') }.
	review comment: 'Rename it' on: review changes first.

	self assert: review hasCommentsNotCopied.
	review recordCopy.
	self deny: review hasCommentsNotCopied
]

{ #category : 'tests' }
OCRReviewCopyTest >> testACommentOnATopicIsNotCopied [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') } guide: 'Topics:
# Speed
- A>>#a'.
	review comment: 'Too slow' on: review guide topics first.

	self assert: review hasCommentsNotCopied
]

{ #category : 'tests' }
OCRReviewCopyTest >> testACommentRemovedBeforeAnyCopyLeavesNothingToCopy [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') }.
	review comment: 'Rename it' on: review changes first.
	review comment: '' on: review changes first.

	self deny: review hasCommentsNotCopied
]

{ #category : 'tests' }
OCRReviewCopyTest >> testACommentWrittenAfterTheCopyIsNotCopied [

	| review |
	review := self reviewWith: {
		          (self methodChange: #a class: 'A').
		          (self methodChange: #b class: 'A') }.
	review comment: 'Rename it' on: review changes first.
	review recordCopy.

	review comment: 'And this one' on: review changes second.

	self assert: review hasCommentsNotCopied
]

{ #category : 'tests' }
OCRReviewCopyTest >> testAGeneralCommentIsNotCopied [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') }.
	review generalComment: 'Looks good'.

	self assert: review hasCommentsNotCopied
]

{ #category : 'tests' }
OCRReviewCopyTest >> testANewReviewHasNothingToCopy [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') }.

	self deny: review hasCommentsNotCopied
]

{ #category : 'tests' }
OCRReviewCopyTest >> testARefreshKeepsWhatWasCopied [

	| review refreshed |
	review := self reviewWith: { (self methodChange: #a class: 'A') }.
	review comment: 'Rename it' on: review changes first.
	review recordCopy.

	refreshed := self reviewWith: { (self methodChange: #a class: 'A') }.
	refreshed continueFrom: review.

	self deny: refreshed hasCommentsNotCopied
]

{ #category : 'tests' }
OCRReviewCopyTest >> testAnEditedPullRequestIsNotCopied [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') } guide: 'Title: Faster
Draft body.
Topics:
# Speed
- A>>#a'.
	review pullRequest: (OCRPullRequest title: 'Faster parsing' body: 'Draft body.').

	self assert: review hasCommentsNotCopied.
	review recordCopy.
	self deny: review hasCommentsNotCopied
]
