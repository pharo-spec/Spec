Class {
	#name : 'SpListAdapterSingleSelectionTest',
	#superclass : 'SpAbstractListAdapterSingleSelectionTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpListAdapterSingleSelectionTest >> classToTest [
	^ SpListPresenter
]

{ #category : 'tests - model-to-widget' }
SpListAdapterSingleSelectionTest >> testSelectAfterChangingItemsSelectsInWidget [

	self openInstance.

	presenter
		items: #( 40 50 60 70 );
		selectIndex: 3.

	self assert: self adapter selectedIndexes equals: #( 3 )
]
