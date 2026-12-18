Class {
	#name : 'SpTableAdapterSingleSelectionTest',
	#superclass : 'SpAbstractListAdapterSingleSelectionTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpTableAdapterSingleSelectionTest >> classToTest [
	^ SpTablePresenter
]

{ #category : 'initialization' }
SpTableAdapterSingleSelectionTest >> initializeTestedInstance [ 

	super initializeTestedInstance.
	presenter addColumn: (SpStringTableColumn evaluated: [:e | e displayString]).
]

{ #category : 'tests - model-to-widget' }
SpTableAdapterSingleSelectionTest >> testSelectAfterChangingItemsSelectsInWidget [

	self openInstance.

	presenter
		items: #( 40 50 60 70 );
		selectIndex: 3.

	self assert: self adapter selectedIndexes equals: #( 3 )
]
