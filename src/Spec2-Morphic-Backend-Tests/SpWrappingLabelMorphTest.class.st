Class {
	#name : 'SpWrappingLabelMorphTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Backend-Tests-Support',
	#package : 'Spec2-Morphic-Backend-Tests',
	#tag : 'Support'
}

{ #category : 'tests' }
SpWrappingLabelMorphTest >> testBiggerFontMakesTheLabelHigher [

	| label height |
	label := SpWrappingLabelMorph new.
	label contents: 'Text'.
	height := label height.

	label font: (LogicalFont familyName: label font familyName pointSize: 30).

	self assert: label height > height
]

{ #category : 'tests' }
SpWrappingLabelMorphTest >> testKeyboardFocusDoesNotShowATextCursor [
	"Unlike the labels, the links can take the focus"

	| label |
	label := SpWrappingLabelMorph new.
	label contents: 'Text'.

	label keyboardFocusChange: true.

	self deny: label hasFocus
]
