"
I am the pull request in the overview of the review window: the title and the body of the pull request the changes will become (an OCRPullRequest).

The agent drafts them at the top of the review guide; the reviewer edits them here. Copy review includes them when they were edited, and the agent opens the pull request from them.

The body has two tabs, as on GitHub: Preview, shown first, renders its Markdown with Microdown, and Write edits its source.
"
Class {
	#name : 'OCRPullRequestPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'titleInput',
		'bodyText',
		'changedBlock',
		'previewText',
		'bodyTabs'
	],
	#category : 'ObscureCodeReviewer-UI',
	#package : 'ObscureCodeReviewer',
	#tag : 'UI'
}

{ #category : 'initialization' }
OCRPullRequestPresenter >> connectPresenters [

	titleInput whenTextChangedDo: [ self notifyChange ].
	bodyText whenTextChangedDo: [
		self renderPreview.
		self notifyChange ]
]

{ #category : 'layout' }
OCRPullRequestPresenter >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  spacing: 5;
		  add: titleInput expand: false;
		  add: bodyTabs;
		  yourself
]

{ #category : 'initialization' }
OCRPullRequestPresenter >> initialize [

	super initialize.
	changedBlock := [ :pullRequest |  ]
]

{ #category : 'initialization' }
OCRPullRequestPresenter >> initializePresenters [

	titleInput := self newTextInput
		              placeholder: 'Title';
		              yourself.
	bodyText := self newText
		            placeholder: 'Description (Markdown)';
		            yourself.
	previewText := self instantiate: MicTextPresenter.
	bodyTabs := self newNotebook
		            addPage: (SpNotebookPage title: 'Write' provider: [ bodyText ]);
		            addPage: (SpNotebookPage title: 'Preview' provider: [ previewText ]);
		            selectPageIndex: 2;
		            yourself
]

{ #category : 'private' }
OCRPullRequestPresenter >> notifyChange [

	changedBlock value: (OCRPullRequest title: titleInput text asString body: bodyText text asString)
]

{ #category : 'rendering' }
OCRPullRequestPresenter >> renderPreview [
	"Microdown fails on some texts; the preview then says why, and the Write tab still shows the source."

	previewText text: ([ self renderedTextOf: bodyText text asString ]
			 on: Error
			 do: [ :error | ('Could not render with Microdown ({1}): the Write tab shows the source.' format: { error description }) asText ])
]

{ #category : 'rendering' }
OCRPullRequestPresenter >> renderedTextOf: aString [

	^ Microdown asRichText: aString
]

{ #category : 'testing' }
OCRPullRequestPresenter >> selectedTabTitle [

	^ bodyTabs selectedPage title
]

{ #category : 'api' }
OCRPullRequestPresenter >> showPullRequest: aPullRequest [

	titleInput text: aPullRequest title.
	bodyText text: aPullRequest body
]

{ #category : 'testing' }
OCRPullRequestPresenter >> shownPreview [
	"The body as the Preview tab shows it."

	^ previewText text asString
]

{ #category : 'testing' }
OCRPullRequestPresenter >> tabTitles [

	^ bodyTabs pages collect: [ :each | each title ] as: Array
]

{ #category : 'events' }
OCRPullRequestPresenter >> whenPullRequestChangedDo: aBlock [
	"aBlock receives the edited OCRPullRequest."

	changedBlock := aBlock
]
