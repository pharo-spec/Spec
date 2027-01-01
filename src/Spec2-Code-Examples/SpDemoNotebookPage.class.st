"
Description
--------------------

Demo page for SpecDemoNotebookPresenter
"
Class {
	#name : 'SpDemoNotebookPage',
	#superclass : 'SpDemoPage',
	#category : 'Spec2-Code-Examples-Demo-Notebook',
	#package : 'Spec2-Code-Examples',
	#tag : 'Demo-Notebook'
}

{ #category : 'specs' }
SpDemoNotebookPage class >> pageName [
	^ 'Notebook'
]

{ #category : 'initialization' }
SpDemoNotebookPage class >> priority [

	^ 1100
]

{ #category : 'initialization' }
SpDemoNotebookPage >> pageClass [
	^ SpDemoNotebookPresenter
]
