"
Adapt the presenter on a stub view that displays no real UI elements.
"
Class {
	#name : 'SpStubListAdapter',
	#superclass : 'SpStubAbstractAdapter',
	#category : 'Spec2-Adapters-Stub-Adapters',
	#package : 'Spec2-Adapters-Stub',
	#tag : 'Adapters'
}

{ #category : 'factory' }
SpStubListAdapter >> buildWidget [

	^ SpStubListView new
]

{ #category : 'factory' }
SpStubListAdapter >> refreshWidgetHeaderTitle [

]

{ #category : 'factory' }
SpStubListAdapter >> refreshWidgetList [

]

{ #category : 'factory' }
SpStubListAdapter >> refreshWidgetSelection [

]
