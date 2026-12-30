Class {
	#name : 'SpMorphicTextInputFieldFocusTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'tests' }
SpMorphicTextInputFieldFocusTest >> testTakeKeyboardFocusWithoutSelectingDoesNotSelectText [

	| textInput window |
	textInput := SpTextInputFieldPresenter new
		text: 'hello';
		yourself.

	window := textInput open.
	[
		textInput takeKeyboardFocusWithoutSelecting.
		self assert: textInput adapter widget textArea selectionInterval isEmpty ]
		ensure: [ window close ]
]
