Class {
	#name : 'SpDecoratedTreeAdapterTest',
	#superclass : 'SpAbstractDecoratedTextAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpDecoratedTreeAdapterTest >> classToTest [

	^ SpTreePresenter
]

{ #category : 'initialization' }
SpDecoratedTreeAdapterTest >> initializeTestedInstance [

	presenter roots: #( 'item' )
]
