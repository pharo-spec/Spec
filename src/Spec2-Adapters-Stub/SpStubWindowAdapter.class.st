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
SpStubWindowAdapter >> centeredRelativeTo: aWindowPresenter [
]

{ #category : 'factory' }
SpStubWindowAdapter >> close [
]

{ #category : 'factory' }
SpStubWindowAdapter >> delete [
]

{ #category : 'protocol' }
SpStubWindowAdapter >> moveTo: aPoint [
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
SpStubWindowAdapter >> resize: aPoint [
]

{ #category : 'factory' }
SpStubWindowAdapter >> title: aString [
]
