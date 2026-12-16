"
I am a package in the Files tree: I group the changes of one package by class. Copy name copies my name, e.g. 'MyProject-Core'. See OCRTreeNode.
"
Class {
	#name : 'OCRPackageNode',
	#superclass : 'OCRContainerNode',
	#category : 'ObscureCodeReviewer-Model',
	#package : 'ObscureCodeReviewer',
	#tag : 'Model'
}

{ #category : 'copying' }
OCRPackageNode >> canCopyName [

	^ true
]

{ #category : 'copying' }
OCRPackageNode >> nameToCopy [

	^ name
]
