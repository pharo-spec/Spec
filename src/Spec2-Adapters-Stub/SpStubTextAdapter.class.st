"
Adapt the presenter on a stub view that displays no real UI elements.
"
Class {
	#name : 'SpStubTextAdapter',
	#superclass : 'SpStubAbstractAdapter',
	#category : 'Spec2-Adapters-Stub-Adapters',
	#package : 'Spec2-Adapters-Stub',
	#tag : 'Adapters'
}

{ #category : 'protocol' }
SpStubTextAdapter >> appendText: aString [
]

{ #category : 'testing' }
SpStubTextAdapter >> backendIncludesEditionMenu [

	^ false
]

{ #category : 'factory' }
SpStubTextAdapter >> buildWidget [

	^ SpStubTextView  new
]

{ #category : 'protocol' }
SpStubTextAdapter >> copyText [
]

{ #category : 'accessing' }
SpStubTextAdapter >> cursorPosition [

	^ 0 @ 0
]

{ #category : 'protocol' }
SpStubTextAdapter >> cutText [
]

{ #category : 'protocol' }
SpStubTextAdapter >> findNextText [
]

{ #category : 'protocol' }
SpStubTextAdapter >> findText [
]

{ #category : 'accessing' }
SpStubTextAdapter >> lineAtCursorPosition [

	^ 0
]

{ #category : 'protocol' }
SpStubTextAdapter >> pasteText [
]

{ #category : 'protocol' }
SpStubTextAdapter >> selectAndPasteText [
]

{ #category : 'protocol' }
SpStubTextAdapter >> setScrollValue: aPoint [
]
