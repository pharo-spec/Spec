"
Adapt the presenter on a stub view that displays no real UI elements.
"
Class {
	#name : 'SpStubWindowAdapter',
	#superclass : 'SpStubAbstractAdapter',
	#category : 'Spec2-Adapters-Stub-Adapters',
	#package : 'Spec2-Adapters-Stub',
	#tag : 'Adapters'
}

{ #category : 'protocol' }
SpStubWindowAdapter >> activate [
]

{ #category : 'factory' }
SpStubWindowAdapter >> addContent: aView toWindow: aSpecWindow [


]

{ #category : 'factory' }
SpStubWindowAdapter >> addPresenterIn: widgetToBuild withSpecLayout: aSpec [

	self
		addContent: (self model presenter buildWithLayout: aSpec)
		toWindow: widgetToBuild
]

{ #category : 'factory' }
SpStubWindowAdapter >> beep [
]

{ #category : 'factory' }
SpStubWindowAdapter >> buildWidget [

	^ SpStubWindowView new
]

{ #category : 'protocol' }
SpStubWindowAdapter >> centered [
]

{ #category : 'factory' }
SpStubWindowAdapter >> close [
]

{ #category : 'factory' }
SpStubWindowAdapter >> delete [
]

{ #category : 'testing' }
SpStubWindowAdapter >> isMaximized [

	^ false
]

{ #category : 'testing' }
SpStubWindowAdapter >> isMinimized [

	^ false
]

{ #category : 'testing' }
SpStubWindowAdapter >> isTopWindow [

	^ false
]

{ #category : 'protocol' }
SpStubWindowAdapter >> lastPresenterFocused [

	^ nil
]

{ #category : 'protocol' }
SpStubWindowAdapter >> maximize [
]

{ #category : 'protocol' }
SpStubWindowAdapter >> minimize [
]

{ #category : 'factory' }
SpStubWindowAdapter >> open [

	self presenter windowIsOpened
]

{ #category : 'factory' }
SpStubWindowAdapter >> openWithDeferredAction: aBlock [

	self presenter windowIsOpened
]

{ #category : 'protocol' }
SpStubWindowAdapter >> rebuildWithSpecLayout: aSpecLayout [
]

{ #category : 'protocol' }
SpStubWindowAdapter >> restore [
]

{ #category : 'accessing' }
SpStubWindowAdapter >> size [

	^ 0 @ 0
]

{ #category : 'factory' }
SpStubWindowAdapter >> title: aString [
]
