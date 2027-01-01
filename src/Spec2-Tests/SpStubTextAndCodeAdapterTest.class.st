Class {
	#name : 'SpStubTextAndCodeAdapterTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests',
	#package : 'Spec2-Tests'
}

{ #category : 'tests' }
SpStubTextAndCodeAdapterTest >> testStubCodeAdapterRespondsToCodePresenterProtocol [

	| adapter |
	adapter := SpStubCodeAdapter new.
	self shouldnt: [ adapter insertPopoverAfterCurrentSelection: nil style: 'popover' ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter interactionModel: nil ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter refreshStyling ] raise: MessageNotUnderstood.
	self assert: (adapter userActionDuring: [ 42 ]) equals: 42
]

{ #category : 'tests' }
SpStubTextAndCodeAdapterTest >> testStubTextAdapterRespondsToTextPresenterProtocol [

	| adapter |
	adapter := SpStubTextAdapter new.
	self shouldnt: [ adapter appendText: 'abc' ] raise: MessageNotUnderstood.
	self assert: adapter backendIncludesEditionMenu equals: false.
	self shouldnt: [ adapter copyText ] raise: MessageNotUnderstood.
	self assert: adapter cursorPosition equals: 0 @ 0.
	self shouldnt: [ adapter cutText ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter findNextText ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter findText ] raise: MessageNotUnderstood.
	self assert: adapter lineAtCursorPosition equals: 0.
	self shouldnt: [ adapter pasteText ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter selectAndPasteText ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter setScrollValue: 0 @ 0 ] raise: MessageNotUnderstood
]

{ #category : 'tests' }
SpStubTextAndCodeAdapterTest >> testStubTextInputFieldAdapterRespondsToFocusProtocol [

	| adapter |
	adapter := SpStubTextInputFieldAdapter new.
	self shouldnt: [ adapter takeKeyboardFocusWithoutSelecting ] raise: MessageNotUnderstood
]
