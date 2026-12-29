Class {
	#name : 'SpAbstractBackendForTest',
	#superclass : 'Object',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpAbstractBackendForTest >> boundsOf: anAdapter [
	"Hook. I answer the bounds of the widget of anAdapter, in coordinates shared by all the widgets of its window, so that tests can compare them without knowing the widget."

	^ self subclassResponsibility
]

{ #category : 'testing' }
SpAbstractBackendForTest >> emulateClick: mouseButtonCode onTest: anAdapterTest [ 

	anAdapterTest openInstance.

	MouseButtonEvent yellowButton = mouseButtonCode 
		ifTrue: [ anAdapterTest adapter sendRightClickEvent ].

	MouseButtonEvent redButton = mouseButtonCode 
		ifTrue: [ anAdapterTest adapter clicked ].

	self waitUntilUIRedrawed
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> extentShownByImage: anAdapter [
	"Answer the extent of the picture we see in an image, with the part that does not fit in its widget."

	^ self subclassResponsibility
]

{ #category : 'testing' }
SpAbstractBackendForTest >> layOutWindowOf: aTest [
	"Hook. I lay out the window of aTest, as the UI would, so that its widgets have their final bounds."

	self waitUntilUIRedrawed
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> stylesInFirstRowOf: anAdapter [
	"Answer a set of the styles of the first text we see in the first row of a list, a table or a tree: #bold, #italic, #strikethrough and #underline."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> stylesShownByLabel: anAdapter [
	"Answer a set of the styles of the text we see in a label: #bold, #italic, #strikethrough and #underline."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> textShownByLabel: anAdapter [
	"Answer the text we see in a label. A text that is too long ends with '...'."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> textsInFirstRowOf: anAdapter [
	"Answer the texts we see in the first row of a table or a tree, from left to right.
	A text that is too long ends with '...'."

	^ self subclassResponsibility
]

{ #category : 'testing' }
SpAbstractBackendForTest >> waitUntilUIRedrawed [
	"Hook. I wait until the UI has been redrawn and events have been handled."
]
