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
