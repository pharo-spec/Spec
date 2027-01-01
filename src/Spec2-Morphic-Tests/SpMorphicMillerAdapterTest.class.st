Class {
	#name : 'SpMorphicMillerAdapterTest',
	#superclass : 'SpBaseTest',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'accessing' }
SpMorphicMillerAdapterTest class >> resources [

	^ { SpWorldResource }
]

{ #category : 'tests' }
SpMorphicMillerAdapterTest >> testChildrenReturnsChildMorphs [

	| presenter window |
	presenter := SpMillerColumnPresenter new.
	presenter addPresenter: (SpListPresenter new items: #('A'); yourself).
	presenter addPresenter: (SpListPresenter new items: #('B'); yourself).

	window := presenter open.
	[
		self assert: presenter adapter children size equals: 2 ]
		ensure: [ window close ]
]
