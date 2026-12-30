"
I run the tests of the look of a label on a label that wraps, because a backend can show it with another widget.
"
Class {
	#name : 'SpDecoratedWrappingLabelAdapterTest',
	#superclass : 'SpDecoratedLabelAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'initialization' }
SpDecoratedWrappingLabelAdapterTest >> initializeTestedInstance [

	super initializeTestedInstance.
	presenter beWrap
]
