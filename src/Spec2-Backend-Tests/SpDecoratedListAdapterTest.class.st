Class {
	#name : 'SpDecoratedListAdapterTest',
	#superclass : 'SpAbstractDecoratedTextAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpDecoratedListAdapterTest >> classToTest [

	^ SpListPresenter
]

{ #category : 'initialization' }
SpDecoratedListAdapterTest >> initializeTestedInstance [

	presenter items: #( 'item' )
]
