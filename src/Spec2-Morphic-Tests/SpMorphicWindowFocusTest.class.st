Class {
	#name : 'SpMorphicWindowFocusTest',
	#superclass : 'SpBaseTest',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'tests' }
SpMorphicWindowFocusTest >> testLastPresenterFocusedReturnsFocusedPresenter [

	| textInput window |
	textInput := SpTextInputFieldPresenter new
		text: 'hi';
		yourself.

	window := textInput open.
	[
		textInput takeKeyboardFocus.
		self assert: window lastPresenterFocused identicalTo: textInput ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicWindowFocusTest >> testNotebookHasKeyboardFocusAfterTakingIt [

	| notebook window |
	notebook := SpNotebookPresenter new.
	notebook addPage: (SpNotebookPage title: 'Page' provider: [ SpLabelPresenter new ]).

	window := notebook open.
	[
		notebook takeKeyboardFocus.
		self assert: notebook hasKeyboardFocus ] ensure: [ window close ]
]
