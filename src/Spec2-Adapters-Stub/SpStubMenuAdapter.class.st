"
Adapt the presenter on a stub view that displays no real UI elements.
"
Class {
	#name : 'SpStubMenuAdapter',
	#superclass : 'SpStubAbstractAdapter',
	#category : 'Spec2-Adapters-Stub-Adapters',
	#package : 'Spec2-Adapters-Stub',
	#tag : 'Adapters'
}

{ #category : 'factory' }
SpStubMenuAdapter >> buildWidget [

	^ SpStubMenuView new
]

{ #category : 'protocol' }
SpStubMenuAdapter >> openAt: aPosition [
]

{ #category : 'protocol' }
SpStubMenuAdapter >> openAtPointer [
]
