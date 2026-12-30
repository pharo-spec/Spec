"
Adapt the presenter on a stub view that displays no real UI elements.
"
Class {
	#name : 'SpStubTextInputFieldAdapter',
	#superclass : 'SpStubAbstractAdapter',
	#category : 'Spec2-Adapters-Stub-Adapters',
	#package : 'Spec2-Adapters-Stub',
	#tag : 'Adapters'
}

{ #category : 'factory' }
SpStubTextInputFieldAdapter >> buildWidget [

	^ SpStubTextInputFieldView new
]

{ #category : 'protocol' }
SpStubTextInputFieldAdapter >> takeKeyboardFocusWithoutSelecting [
]
