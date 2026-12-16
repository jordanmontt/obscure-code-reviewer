"
I am a code review: the changes between a base commit and the image, for one repository, and what the reviewer did with them: comments (an OCRReviewComments), reviewed marks and pull request edits.

Comments are attached to changes and topics by their reference (e.g. 'MyClass>>#myMethod'). There is also one general comment for the whole review.

	review := OCRReview
		repositoryName: 'my-project'
		reviewBase: (OCRReviewBase base: OCRLastCommitBase new commitId: 'abc1234')
		changes: someChanges.
	review comment: 'Please rename this' on: aChange.
	review feedback ""Markdown, ready to paste to the agent""
"
Class {
	#name : 'OCRReview',
	#superclass : 'Object',
	#instVars : [
		'repositoryName',
		'changes',
		'comments',
		'guide',
		'pullRequest',
		'reviewedChanges',
		'reviewBase',
		'copiedComments',
		'copiedPullRequest'
	],
	#category : 'ObscureCodeReviewer-Model',
	#package : 'ObscureCodeReviewer',
	#tag : 'Model'
}

{ #category : 'instance creation' }
OCRReview class >> repositoryName: aRepositoryName reviewBase: aReviewBase changes: someChanges [

	^ self new setRepositoryName: aRepositoryName reviewBase: aReviewBase changes: someChanges
]

{ #category : 'reviewed marks' }
OCRReview >> areAllReviewed: someChanges [
	"Nothing to review counts as not reviewed, so empty nodes are never marked."

	^ someChanges isNotEmpty and: [ someChanges allSatisfy: [ :each | self isReviewed: each ] ]
]

{ #category : 'accessing' }
OCRReview >> base [
	"What my changes are compared to: an OCRLastCommitBase or an OCRSplitBase. A refresh uses the same base."

	^ reviewBase base
]

{ #category : 'accessing' }
OCRReview >> baseLabel [
	"Describes the base commit of the review, e.g. 'abc1234 (split from main)'."

	^ reviewBase label
]

{ #category : 'accessing' }
OCRReview >> baseWarning [
	"Why the base may be wrong, e.g. 'main (d274ab5) is behind origin/main (ae02d54)'; empty when it is not."

	^ reviewBase warning
]

{ #category : 'accessing' }
OCRReview >> changes [

	^ changes
]

{ #category : 'marks' }
OCRReview >> changesInTreeOrder [
	"My changes in the order of the Files tree."

	| ordered |
	ordered := OrderedCollection new.
	self structuralTree do: [ :section | ordered addAll: section changesBelow ].
	^ ordered
]

{ #category : 'comments' }
OCRReview >> comment: aString on: anItem [
	"anItem is a change or a topic. An empty comment removes the comment."

	comments comment: aString on: anItem
]

{ #category : 'comments' }
OCRReview >> commentAtReference: aReference [

	^ comments commentAtReference: aReference
]

{ #category : 'comments' }
OCRReview >> commentOn: anItem [
	"My comment on anItem (a change or a topic), or an empty string."

	^ comments commentOn: anItem
]

{ #category : 'comments' }
OCRReview >> commentedReferences [
	"The references of the changes and topics I have a comment on, sorted."

	^ comments commentedReferences
]

{ #category : 'refreshing' }
OCRReview >> continueFrom: aReview [
	"I am a newer computation of aReview: keep what the reviewer did. Set my guide first."

	self takeCommentsFrom: aReview.
	self takeMarksFrom: aReview.
	self takePullRequestFrom: aReview.
	self takeCopyFrom: aReview
]

{ #category : 'copying' }
OCRReview >> copiedComments [

	^ copiedComments
]

{ #category : 'copying' }
OCRReview >> copiedPullRequest [

	^ copiedPullRequest
]

{ #category : 'feedback' }
OCRReview >> feedback [
	"Answer my comments as Markdown, ready to paste to the agent."

	^ OCRFeedbackWriter new feedbackFor: self
]

{ #category : 'comments' }
OCRReview >> generalComment [

	^ comments general
]

{ #category : 'comments' }
OCRReview >> generalComment: aString [

	comments general: aString
]

{ #category : 'accessing' }
OCRReview >> guide [
	"The topics the agent wrote for these changes (see OCRReviewGuide). Empty when there is none."

	^ guide
]

{ #category : 'accessing' }
OCRReview >> guide: aGuide [
	"My pull request starts as the agent's draft in aGuide."

	guide := aGuide.
	pullRequest := aGuide pullRequest
]

{ #category : 'topics' }
OCRReview >> guideWarnings [

	^ (OCRTopicTreeBuilder changes: changes guide: guide) warnings
]

{ #category : 'testing' }
OCRReview >> hasBaseWarning [

	^ reviewBase hasWarning
]

{ #category : 'comments' }
OCRReview >> hasCommentOn: anItem [

	^ comments hasCommentOn: anItem
]

{ #category : 'copying' }
OCRReview >> hasCommentsNotCopied [
	"Whether closing my window would lose what the reviewer wrote since the last Copy review: a comment, or the pull request when they edited it."

	^ comments ~= copiedComments or: [ self isPullRequestEdited and: [ pullRequest ~= copiedPullRequest ] ]
]

{ #category : 'refreshing' }
OCRReview >> includesItemReferenced: aReference [
	"A change or a topic."

	^ (changes anySatisfy: [ :each | each reference = aReference ]) or: [ guide includesTopicReferenced: aReference ]
]

{ #category : 'initialization' }
OCRReview >> initialize [

	super initialize.
	comments := OCRReviewComments new.
	copiedComments := OCRReviewComments new.
	reviewedChanges := Dictionary new.
	self guide: OCRReviewGuide empty.
	copiedPullRequest := pullRequest
]

{ #category : 'testing' }
OCRReview >> isEmpty [

	^ changes isEmpty
]

{ #category : 'pull request' }
OCRReview >> isPullRequestEdited [
	"Whether the reviewer changed the agent's draft."

	^ pullRequest ~= guide pullRequest
]

{ #category : 'marks' }
OCRReview >> isReviewed: aChange [

	^ reviewedChanges includesKey: aChange reference
]

{ #category : 'marks' }
OCRReview >> markReviewed: aChange [

	reviewedChanges at: aChange reference put: aChange
]

{ #category : 'guide' }
OCRReview >> notesAbout: aChange [
	"What the guide says about aChange alone: why. Empty when nothing."

	^ (guide whyOf: aChange reference) ifEmpty: [ '' ] ifNotEmpty: [ :why | 'Why: ' , why ]
]

{ #category : 'pull request' }
OCRReview >> pullRequest [
	"The pull request description, as the reviewer edited it."

	^ pullRequest
]

{ #category : 'pull request' }
OCRReview >> pullRequest: aPullRequest [

	pullRequest := aPullRequest
]

{ #category : 'copying' }
OCRReview >> recordCopy [
	"Copy review copied my feedback: what is written so far would no longer be lost."

	copiedComments := comments copy.
	copiedPullRequest := pullRequest
]

{ #category : 'accessing' }
OCRReview >> repositoryName [

	^ repositoryName
]

{ #category : 'refreshing' }
OCRReview >> reviewedChangeReferenced: aReference ifNone: aBlock [

	^ reviewedChanges at: aReference ifAbsent: aBlock
]

{ #category : 'marks' }
OCRReview >> reviewedCount [

	^ changes count: [ :each | self isReviewed: each ]
]

{ #category : 'initialization' }
OCRReview >> setRepositoryName: aRepositoryName reviewBase: aReviewBase changes: someChanges [

	repositoryName := aRepositoryName.
	reviewBase := aReviewBase.
	changes := someChanges asOrderedCollection
]

{ #category : 'structural tree' }
OCRReview >> structuralTree [
	"Answer my changes as tree nodes: section > package > class > method."

	^ OCRStructuralTreeBuilder new treeFor: changes
]

{ #category : 'comments' }
OCRReview >> takeCommentsFrom: aReview [
	"Keep the comments of aReview, an older review of the same repository. Set my guide first.
	Comments on changes or topics that I no longer have are moved into my general comment, so nothing is lost."

	comments general: aReview generalComment.
	aReview commentedReferences do: [ :reference |
		(self includesItemReferenced: reference)
			ifTrue: [ comments comment: (aReview commentAtReference: reference) onReference: reference ]
			ifFalse: [ comments addLostComment: (aReview commentAtReference: reference) on: reference ] ]
]

{ #category : 'refreshing' }
OCRReview >> takeCopyFrom: aReview [
	"What was copied from aReview stays copied."

	copiedComments := aReview copiedComments.
	copiedPullRequest := aReview copiedPullRequest
]

{ #category : 'refreshing' }
OCRReview >> takeMarksFrom: aReview [
	"A change stays marked as reviewed only while its code is the same."

	changes do: [ :each | (self was: each reviewedIn: aReview) ifTrue: [ self markReviewed: each ] ]
]

{ #category : 'refreshing' }
OCRReview >> takePullRequestFrom: aReview [
	"The reviewer's edits win over a new draft of the agent."

	aReview isPullRequestEdited ifTrue: [ pullRequest := aReview pullRequest ]
]

{ #category : 'topics' }
OCRReview >> topicTree [
	"Answer my changes grouped by the topics of my guide."

	^ (OCRTopicTreeBuilder changes: changes guide: guide) tree
]

{ #category : 'marks' }
OCRReview >> unmarkReviewed: aChange [

	reviewedChanges removeKey: aChange reference ifAbsent: [ ^ self ]
]

{ #category : 'marks' }
OCRReview >> unreviewedChanges [
	"In the order of the Files tree."

	^ self changesInTreeOrder reject: [ :each | self isReviewed: each ]
]

{ #category : 'refreshing' }
OCRReview >> was: aChange reviewedIn: aReview [

	| old |
	old := aReview reviewedChangeReferenced: aChange reference ifNone: [ ^ false ].
	^ old hasSameSourcesAs: aChange
]
