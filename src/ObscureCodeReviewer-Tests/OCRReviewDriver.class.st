"
I drive a review window the way a reviewer does: select a change, run an action by the name on its button, comment, read what is shown. The tests of the window talk to me, not to its presenters, so a change of layout changes me and not them.

The window is never opened. Refresh and Apply get the review given with #nextReview: (see OCRReviewPresenterStub).
"
Class {
	#name : 'OCRReviewDriver',
	#superclass : 'Object',
	#instVars : [
		'presenter',
		'window'
	],
	#category : 'ObscureCodeReviewer-Tests',
	#package : 'ObscureCodeReviewer-Tests'
}

{ #category : 'instance creation' }
OCRReviewDriver class >> on: aReview [

	^ self new setReview: aReview
]

{ #category : 'actions' }
OCRReviewDriver >> actionNamed: aString [
	"The action whose button reads aString now, or read it before (Reviewed reads Unmark once reviewed)."

	^ presenter actionsOnScreen detect: [ :each | each name = aString or: [ each dynamicName = aString ] ]
]

{ #category : 'actions' }
OCRReviewDriver >> actionsOnScreen [
	"The names of all the buttons and menu items, enabled or not, sorted."

	^ (presenter actionsOnScreen collect: [ :each | each name ] as: Array) sort
]

{ #category : 'accessing' }
OCRReviewDriver >> application [

	^ presenter application
]

{ #category : 'actions' }
OCRReviewDriver >> applyGuide: aString [
	"Paste aString as the guide and apply it."

	presenter applyGuide: aString
]

{ #category : 'selecting' }
OCRReviewDriver >> canComment [
	"Whether the comment pane takes a comment on the selection."

	^ presenter hasSelectedCommentable
]

{ #category : 'actions' }
OCRReviewDriver >> canDoInTreeMenu: aString [

	| item |
	item := self treeMenuItemNamed: aString.
	^ item isVisible and: [ item canBeExecuted ]
]

{ #category : 'actions' }
OCRReviewDriver >> canPress: aKeyCombination [

	^ (self shortcutKeyed: aKeyCombination) canBeExecuted
]

{ #category : 'selecting' }
OCRReviewDriver >> click: aReference [
	"Click the row of the change or topic written aReference, e.g. 'MyClass>>#myMethod'."

	presenter selectItemReferenced: aReference
]

{ #category : 'actions' }
OCRReviewDriver >> clickInFinishDialog: aString [
	"Click the button reading aString in the open Finish review dialog."

	| button |
	button := presenter finishReview window buttons detect: [ :each | each label = aString ].
	button click
]

{ #category : 'selecting' }
OCRReviewDriver >> clickRows: someNames [
	"Select the rows with these names, e.g. a package, or several changes with Cmd+click."

	presenter sidebar selectRowsNamed: someNames
]

{ #category : 'window' }
OCRReviewDriver >> closeWindow [

	window ifNotNil: [ window close ]
]

{ #category : 'window' }
OCRReviewDriver >> closeWindowAnswering: aBoolean [
	"Click the close box of the window. When it asks whether to close, answer aBoolean, without opening a dialog."

	presenter answerToQuestions: aBoolean.
	self closeWindow
]

{ #category : 'selecting' }
OCRReviewDriver >> comment: aString [
	"Type aString in the comment pane of the selection."

	presenter typeComment: aString
]

{ #category : 'reading' }
OCRReviewDriver >> commentMarkUpdates [
	"How many times the window updated which items are commented."

	^ presenter commentMarkUpdates
]

{ #category : 'accessing' }
OCRReviewDriver >> commentMenuItemNames [
	"The names in the right-click menu of a comment pane."

	^ presenter newCommentPane rootCommandsGroup allCommands collect: [ :each | each name ]
]

{ #category : 'reading' }
OCRReviewDriver >> copiedText [
	"What the window last put in the clipboard."

	^ presenter copiedText
]

{ #category : 'actions' }
OCRReviewDriver >> copyReview [
	"Click Finish review, then Copy review in the dialog it opens."

	self do: 'Finish review'.
	self clickInFinishDialog: 'Copy review'
]

{ #category : 'actions' }
OCRReviewDriver >> do: anActionName [
	"Click the button, or the menu item, named anActionName. As for a reviewer, it must be shown and enabled."

	| action |
	action := self actionNamed: anActionName.
	(action isVisible and: [ action canBeExecuted ]) ifFalse: [ self error: anActionName , ' cannot be clicked' ].
	action execute
]

{ #category : 'actions' }
OCRReviewDriver >> doInTreeMenu: aString [
	"Right-click the selection and click the item named aString. As for a reviewer, it must be shown and enabled."

	(self canDoInTreeMenu: aString) ifFalse: [ self error: aString , ' cannot be clicked' ].
	(self treeMenuItemNamed: aString) execute
]

{ #category : 'actions' }
OCRReviewDriver >> enabledActions [
	"The names of the buttons and menu items the reviewer sees and can click now, sorted: where they sit is the layout's business."

	^ ((presenter actionsOnScreen select: [ :each | each isVisible and: [ each canBeExecuted ] ])
		   collect: [ :each | each dynamicName ]
		   as: Array) sort
]

{ #category : 'actions' }
OCRReviewDriver >> finishDialog [
	"The Finish review dialog, as the button opens it, without opening it."

	^ presenter newFinishReview
]

{ #category : 'actions' }
OCRReviewDriver >> finishWithGeneralComment: aString [
	"Click Finish review and type aString as the general comment."

	self finishDialog generalComment: aString
]

{ #category : 'reading' }
OCRReviewDriver >> firstVisibleRow [
	"The first row the tree shows, as it is scrolled. The window must be open."

	^ presenter sidebar firstVisibleRow
]

{ #category : 'reading' }
OCRReviewDriver >> iconOfButton: anActionName [
	"The name of the icon the button or menu item reading anActionName shows now."

	^ (self actionNamed: anActionName) dynamicIconName
]

{ #category : 'actions' }
OCRReviewDriver >> iconOfShortcut: aKeyCombination [

	^ (self shortcutKeyed: aKeyCombination) iconName
]

{ #category : 'selecting' }
OCRReviewDriver >> isSelectingInFiles [
	"Whether the selection is the one of the files view, not of the topics view."

	^ presenter isSelectingInFiles
]

{ #category : 'selecting' }
OCRReviewDriver >> isShowingAChange [

	^ presenter hasSelectedChange
]

{ #category : 'window' }
OCRReviewDriver >> isWindowOpen [

	^ window isOpen
]

{ #category : 'window' }
OCRReviewDriver >> liveDiffWidgets [
	"How many diff widgets of the window are still in memory, shown or not. Morphic lets go of removed widgets when the UI process runs: it gets a moment first."

	(Delay forMilliseconds: 300) wait.
	Smalltalk garbageCollect.
	^ SpMorphicDiffAdapter allInstances count: [ :each | each presenter owner == presenter changeArea ]
]

{ #category : 'window' }
OCRReviewDriver >> liveTreeWidgets [
	"How many tree widgets of the window are still in memory, shown or not (see #liveDiffWidgets)."

	(Delay forMilliseconds: 300) wait.
	Smalltalk garbageCollect.
	^ SpMorphicTreeTableAdapter allInstances count: [ :each | presenter sidebar trees includes: each presenter ]
]

{ #category : 'actions' }
OCRReviewDriver >> menuShortcuts [
	"The keys of the actions in the right-click menu of the changes."

	^ (presenter actions allCommands select: [ :each | each isVisible ] thenCollect: [ :each | each shortcutKey ]) asSet
]

{ #category : 'accessing' }
OCRReviewDriver >> nextReview: aReview [
	"The review Refresh and Apply recompute from the image."

	presenter nextReview: aReview
]

{ #category : 'window' }
OCRReviewDriver >> openWindow [
	"Open the window for real: the tests of what Morphic keeps alive need its widgets. Close it with #closeWindow.
	It gets its size again once open: a headless image has a tiny world, and Morphic shrinks the windows it opens to it."

	window := presenter open.
	window resize: window initialExtent.
	window adapter widget fullBounds
]

{ #category : 'reading' }
OCRReviewDriver >> overviewTopicProgress [

	^ presenter overview shownTopicProgress
]

{ #category : 'reading' }
OCRReviewDriver >> overviewWarnings [

	^ presenter overview shownWarnings
]

{ #category : 'reading' }
OCRReviewDriver >> placeOfButton: anActionName [
	"Where the button reading anActionName is on the screen, once Morphic has laid out the window. The window must be open."

	window adapter widget fullBounds.
	^ (presenter buttonFor: anActionName) adapter widget bounds
]

{ #category : 'actions' }
OCRReviewDriver >> press: aKeyCombination [
	"Press a shortcut of the window, with a row of the tree focused. As for a reviewer, nothing happens when it does not apply."

	| shortcut |
	shortcut := self shortcutKeyed: aKeyCombination.
	shortcut canBeExecuted ifTrue: [ shortcut execute ]
]

{ #category : 'reading' }
OCRReviewDriver >> questions [
	"What the window asked, in order, instead of opening a dialog."

	^ presenter questions
]

{ #category : 'actions' }
OCRReviewDriver >> refresh [
	"Nothing interrupts it, as for a reviewer, whose click runs in the UI process: a test runs in another one, and the UI process could lay out the window halfway."

	[ presenter refresh ] valueUnpreemptively
]

{ #category : 'selecting' }
OCRReviewDriver >> scrollToRow: anInteger [
	"Scroll the tree until this row is visible. The window must be open."

	presenter sidebar scrollToRow: anInteger
]

{ #category : 'selecting' }
OCRReviewDriver >> selectedChangeReference [

	presenter hasSelectedChange ifFalse: [ self error: 'No change is selected' ].
	^ presenter selectedChange reference
]

{ #category : 'initialization' }
OCRReviewDriver >> setReview: aReview [

	presenter := OCRReviewPresenterStub on: aReview.
	presenter nextReview: aReview
]

{ #category : 'actions' }
OCRReviewDriver >> shortcutKeyed: aKeyCombination [

	^ presenter actions allCommands detect: [ :each | each shortcutKey = aKeyCombination ]
]

{ #category : 'selecting' }
OCRReviewDriver >> showFilesView [

	presenter sidebar showFiles
]

{ #category : 'selecting' }
OCRReviewDriver >> showTopicsView [

	presenter sidebar showTopics
]

{ #category : 'reading' }
OCRReviewDriver >> shownKicker [
	"The groups above the selection, e.g. 'Code › MyPackage › MyClass'."

	^ presenter shownKicker
]

{ #category : 'reading' }
OCRReviewDriver >> shownProgress [

	^ presenter shownProgress
]

{ #category : 'reading' }
OCRReviewDriver >> shownTitle [

	^ presenter shownTitle
]

{ #category : 'reading' }
OCRReviewDriver >> shownTopicChanges [

	^ presenter topicPresenter shownChanges collect: [ :each | each reference ] as: Array
]

{ #category : 'reading' }
OCRReviewDriver >> shownTopicExplanation [

	^ presenter topicPresenter shownExplanation
]

{ #category : 'reading' }
OCRReviewDriver >> showsWholeTitle [
	"Whether the title has the room for its whole text, once Morphic has laid out the window. The window must be open."

	| title |
	window adapter widget fullBounds.
	title := presenter titleLabel adapter widget.
	^ title width >= title measureContents x
]

{ #category : 'selecting' }
OCRReviewDriver >> tick: aRowName [
	"Click the reviewed checkbox of the row named aRowName."

	presenter sidebar tickRowNamed: aRowName
]

{ #category : 'selecting' }
OCRReviewDriver >> topRowLabels [
	"The labels of the top rows of the files view, as the reviewer reads them."

	^ presenter topRowLabels
]

{ #category : 'actions' }
OCRReviewDriver >> treeMenuItemNamed: aString [
	"The item named aString in the right-click menu of the trees."

	^ presenter actions allCommands detect: [ :each | each name = aString ]
]

{ #category : 'accessing' }
OCRReviewDriver >> windowTitle [
	"The title of the window, built once as when it opens: a refresh must update it."

	window ifNil: [ window := presenter asWindow ].
	^ window title
]
