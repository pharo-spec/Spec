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

{ #category : 'testing' }
SpAbstractBackendForTest >> layOutWindowOf: aTest [
	"Hook. I lay out the window of aTest, as the UI would, so that its widgets have their final bounds."

	self waitUntilUIRedrawed
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> textShownByLabel: anAdapter [
	"Hook. I answer the text that the label of anAdapter shows on screen: when it is ellipsized (see SpLabelPresenter>>#beEllipsized) and does not fit, what fits of it followed by '...'."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
SpAbstractBackendForTest >> textsInFirstRowOf: anAdapter [
	"Hook. I answer the texts that the first row of the table or tree of anAdapter shows, from left to right, as they are on screen: a text that does not fit in an ellipsized column (see SpStringTableColumn>>#beEllipsized) is what fits of it followed by '...'."

	^ self subclassResponsibility
]

{ #category : 'testing' }
SpAbstractBackendForTest >> waitUntilUIRedrawed [
	"Hook. I wait until the UI has been redrawn and events have been handled."
]
