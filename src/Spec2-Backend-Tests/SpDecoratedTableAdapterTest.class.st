Class {
	#name : 'SpDecoratedTableAdapterTest',
	#superclass : 'SpAbstractDecoratedTextAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpDecoratedTableAdapterTest >> classToTest [

	^ SpTablePresenter
]

{ #category : 'accessing' }
SpDecoratedTableAdapterTest >> decoratedObject [

	^ presenter columns first
]

{ #category : 'initialization' }
SpDecoratedTableAdapterTest >> initializeTestedInstance [

	presenter
		addColumn: (SpStringTableColumn evaluated: #yourself);
		items: #( 'item' )
]
