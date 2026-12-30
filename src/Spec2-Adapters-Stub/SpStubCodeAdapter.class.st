Class {
	#name : 'SpStubCodeAdapter',
	#superclass : 'SpStubAbstractAdapter',
	#category : 'Spec2-Adapters-Stub-Adapters',
	#package : 'Spec2-Adapters-Stub',
	#tag : 'Adapters'
}

{ #category : 'factory' }
SpStubCodeAdapter >> buildWidget [

	^ SpStubCodeView new
]

{ #category : 'protocol' }
SpStubCodeAdapter >> insertPopoverAfterCurrentSelection: aPresenter style: styleName [
]

{ #category : 'accessing' }
SpStubCodeAdapter >> interactionModel: anObject [
]

{ #category : 'protocol' }
SpStubCodeAdapter >> refreshStyling [
]

{ #category : 'protocol' }
SpStubCodeAdapter >> userActionDuring: aBlock [

	^ aBlock value
]
