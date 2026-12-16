"
I test the Topics tree of a review (OCRTopicTreeBuilder): which change goes under which topic, and the warnings about the guide.
"
Class {
	#name : 'OCRTopicTreeTest',
	#superclass : 'OCRTestCase',
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'helpers' }
OCRTopicTreeTest >> additionOf: aSelector class: aClassName in: aPackageName [

	^ OCRMethodChange addition
		  packageName: aPackageName;
		  className: aClassName;
		  selector: aSelector;
		  newSource: aSelector , ' ^ 1';
		  yourself
]

{ #category : 'helpers' }
OCRTopicTreeTest >> removalOf: aSelector class: aClassName from: aPackageName [

	^ OCRMethodChange removal
		  packageName: aPackageName;
		  className: aClassName;
		  selector: aSelector;
		  oldSource: aSelector , ' ^ 1';
		  yourself
]

{ #category : 'tests' }
OCRTopicTreeTest >> testAChangeInTwoTopicsStaysInTheFirst [

	| review tree |
	review := self reviewWith: { (self methodChange: #a class: 'A') } guide: '# First
- A>>#a
# Second
- A>>#a'.

	tree := review topicTree.

	self assert: (self labelsOf: tree first children) equals: #( '~ A>>#a' ).
	self assert: tree second children isEmpty.
	self assert: review guideWarnings asArray equals: #( 'A>>#a is listed in "First" and in "Second"; it stays in "First"' )
]

{ #category : 'tests' }
OCRTopicTreeTest >> testAChangeNotInTheDiffIsAWarning [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') } guide: '# Topic
- A>>#a
- A>>#gone'.

	self assert: (self labelsOf: review topicTree first children) equals: #( '~ A>>#a' ).
	self assert: review guideWarnings asArray equals: #( 'A>>#gone (in "Topic") is not in the diff' )
]

{ #category : 'tests' }
OCRTopicTreeTest >> testAMovedMethodIsShownWhole [

	| review tree |
	review := self
		          reviewWith: {
			          (self removalOf: #a class: 'A' from: 'OldPackage').
			          (self additionOf: #a class: 'A' in: 'NewPackage') }
		          guide: '# Move A
- A>>#a'.

	tree := review topicTree.

	self assert: (self labelsOf: tree) equals: #( 'Move A' ).
	self assert: (self labelsOf: tree first children) equals: #( '- A>>#a' '+ A>>#a' ).
	self assert: tree first changesBelow asIdentitySet equals: review changesInTreeOrder asIdentitySet
]

{ #category : 'tests' }
OCRTopicTreeTest >> testAMovedMethodIsShownWholeWhenItsAdditionComesFirst [

	| review tree |
	review := self
		          reviewWith: {
			          (self additionOf: #a class: 'A' in: 'NewPackage').
			          (self removalOf: #a class: 'A' from: 'OldPackage') }
		          guide: '# Move A
- A>>#a'.

	tree := review topicTree.

	self assert: (self labelsOf: tree) equals: #( 'Move A' ).
	self assert: (self labelsOf: tree first children) equals: #( '+ A>>#a' '- A>>#a' ).
	self assert: tree first changesBelow asIdentitySet equals: review changesInTreeOrder asIdentitySet
]

{ #category : 'tests' }
OCRTopicTreeTest >> testChangesGoUnderTheirTopicInTheGuideOrder [

	| review tree |
	review := self
		          reviewWith: {
			          (self methodChange: #a class: 'A').
			          (self methodChange: #b class: 'A') }
		          guide: '# Topic
- A>>#b
- A>>#a'.

	tree := review topicTree.

	self assert: (self labelsOf: tree) equals: #( 'Topic' ).
	self assert: (self labelsOf: tree first children) equals: #( '~ A>>#b' '~ A>>#a' )
]

{ #category : 'tests' }
OCRTopicTreeTest >> testChangesInThePullRequestAreNotInATopic [

	| review tree |
	review := self reviewWith: { (self methodChange: #a class: 'A') } guide: 'Title: Add a
# Goal
- A>>#a answers a.
Topics:
# Answer a
- A>>#a'.

	tree := review topicTree.

	self assert: (self labelsOf: tree) equals: #( 'Answer a' ).
	self assert: (self labelsOf: tree first children) equals: #( '~ A>>#a' ).
	self assert: review guideWarnings isEmpty
]

{ #category : 'tests' }
OCRTopicTreeTest >> testUnlistedChangesAreNotCoveredByAnyTopic [

	| review tree |
	review := self
		          reviewWith: {
			          (self methodChange: #a class: 'A').
			          (self methodChange: #b class: 'A') }
		          guide: '# Topic
- A>>#a'.

	tree := review topicTree.

	self assert: (self labelsOf: tree) equals: #( 'Topic' 'Not covered by any topic' ).
	self assert: (self labelsOf: tree last children) equals: #( '~ A>>#b' )
]

{ #category : 'tests' }
OCRTopicTreeTest >> testWithoutGuideEverythingIsNotCovered [

	| review |
	review := self reviewWith: { (self methodChange: #a class: 'A') } guide: ''.

	self assert: (self labelsOf: review topicTree) equals: #( 'Not covered by any topic' )
]
