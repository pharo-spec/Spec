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

{ #category : 'accessing' }
SpAbstractBackendForTest >> colorOfCodeStyle: aSymbol [
	"Answer the color of a kind of code element, such as #self, #number or #comment, in the current theme."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> colorOfText: anAdapter at: anIndex [
	"Answer the color of the character that we see at anIndex in a text widget."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> colorShownByLabel: anAdapter [
	"Answer the color of the text we see in a label."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> columnTitlesOf: anAdapter [
	"Answer the titles of the columns of a table, in their order, even when the table hides its headers."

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

{ #category : 'accessing' }
SpAbstractBackendForTest >> fontFamilyShownByLabel: anAdapter [
	"Answer the name of the font family that draws the text of a label."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> fontSizeShownByLabel: anAdapter [
	"Answer the size of the text we see in a label, in pixels."

	^ self subclassResponsibility
]

{ #category : 'testing' }
SpAbstractBackendForTest >> layOutWindowOf: aTest [
	"Hook. I lay out the window of aTest, as the UI would, so that its widgets have their final bounds."

	self waitUntilUIRedrawed
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> linesShownByLabel: anAdapter [
	"Answer the lines we see in a label that wraps, from top to bottom. Each word must fit in the width of the label: a backend can keep the parts of a broken word together."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> numberOfRedoableChangesOf: anAdapter [
	"Answer how many undone changes of its text a user can redo in a text widget."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> numberOfUndoableChangesOf: anAdapter [
	"Answer how many changes of its text a user can undo in a text widget."

	^ self subclassResponsibility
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
SpAbstractBackendForTest >> textBottomShownByLabel: anAdapter [
	"Answer where the last line of a label that wraps ends, in the coordinates of #boundsOf:. It is under the bottom of the label when the label is too low for its text."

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
