Class {
	#name : 'SpTreePresenterTest',
	#superclass : 'SpAbstractTreePresenterTest',
	#category : 'Spec2-Tests-Core-Widgets',
	#package : 'Spec2-Tests',
	#tag : 'Core-Widgets'
}

{ #category : 'accessing' }
SpTreePresenterTest >> classToTest [

	^ SpTreePresenter
]

{ #category : 'private' }
SpTreePresenterTest >> selectedPathAfterOpening: aTree [

	| openedWindow |
	openedWindow := aTree open.
	^ [ aTree selection selectedPath ] ensure: [ openedWindow close ]
]

{ #category : 'tests' }
SpTreePresenterTest >> testExpandAllPreservesSelectedNestedPath [

	| tree openedWindow |
	tree := self treeExpandingRoots: true.
	openedWindow := tree open.
	[
		tree selectPath: #( 1 2 ).
		tree expandAll.
		self assert: tree selection selectedPath equals: #( 1 2 ) ]
		ensure: [ openedWindow close ]
]

{ #category : 'tests' }
SpTreePresenterTest >> testExpandPathOnAlreadyExpandedRowPreservesSelectedNestedPath [

	| tree openedWindow |
	tree := self treeExpandingRoots: true.
	openedWindow := tree open.
	[
		tree selectPath: #( 1 2 ).
		tree expandPath: #( 1 ).
		self assert: tree selection selectedPath equals: #( 1 2 ) ]
		ensure: [ openedWindow close ]
]

{ #category : 'tests' }
SpTreePresenterTest >> testExpandPathsPreservesSelectedNestedPath [

	| tree openedWindow |
	tree := self treeExpandingRoots: true.
	openedWindow := tree open.
	[
		tree selectPath: #( 1 2 ).
		tree expandPaths: #( #( 1 ) ).
		self assert: tree selection selectedPath equals: #( 1 2 ) ]
		ensure: [ openedWindow close ]
]

{ #category : 'tests' }
SpTreePresenterTest >> testNestedPathSelectedBeforeOpeningACollapsedTreeIsKept [

	| tree |
	tree := self treeExpandingRoots: false.
	tree selectPath: #( 1 2 ).
	self assert: (self selectedPathAfterOpening: tree) equals: #( 1 2 )
]

{ #category : 'tests' }
SpTreePresenterTest >> testNestedPathSelectedBeforeOpeningAnExpandedTreeIsKept [

	| tree |
	tree := self treeExpandingRoots: true.
	tree selectPath: #( 1 2 ).
	self assert: (self selectedPathAfterOpening: tree) equals: #( 1 2 )
]

{ #category : 'tests' }
SpTreePresenterTest >> testSelectedItemsInSingleSelection [

	presenter beSingleSelection.
	self assertEmpty: presenter selectedItems.

	presenter selectPath: #( 1 ).

	self assert: presenter selectedItems equals: { presenter selectedItem }
]

{ #category : 'tests' }
SpTreePresenterTest >> testSelectionIsNotEmpty [

	self deny: presenter selection isNotEmpty.

	presenter selectPath: #( 1 ).

	self assert: presenter selection isNotEmpty
]

{ #category : 'tests' }
SpTreePresenterTest >> testWhenSelectedItemChangedDoNotFiredIfWeSelectTheSameElementsInMultipleSelection [

	presenter beMultipleSelection.

	presenter selectPaths: #( #( 1 ) #( 2 1 ) ).

	presenter whenSelectedItemChangedDo: [ :item | self fail: 'We should not trigger this block if we set the same paths' ].

	presenter selectPaths: #( #( 1 ) #( 2 1 ) )
]

{ #category : 'tests' }
SpTreePresenterTest >> testWhenSelectedItemChangedDoNotFiredIfWeSelectTheSameElementsInSingleSelection [

	presenter beSingleSelection.

	presenter selectPath: #( 1 ).

	presenter whenSelectedItemChangedDo: [ :item | self fail: 'We should not trigger this block if we set the same paths' ].

	presenter selectPath: #( 1 )
]

{ #category : 'tests' }
SpTreePresenterTest >> testWhenSelectedItemChangedDoNotFiredIfWeSelectTheSameElementsWithDifferentCollectionInMultipleSelection [

	presenter beMultipleSelection.

	presenter selectPaths: #( #( 1 ) #( 2 1 ) ).

	presenter whenSelectedItemChangedDo: [ :item | self fail: 'We should not trigger this block if we set the same paths' ].

	presenter selectPaths: #( #( 1 ) #( 2 1 ) ) asOrderedCollection
]

{ #category : 'tests' }
SpTreePresenterTest >> testWhenSelectedItemChangedDoNotFiredIfWeSelectTheSameElementsWithDifferentCollectionInSingleSelection [

	presenter beSingleSelection.

	presenter selectPath: #( 1 ).

	presenter whenSelectedItemChangedDo: [ :item | self fail: 'We should not trigger this block if we set the same paths' ].

	presenter selectPath: #( 1 ) asOrderedCollection
]

{ #category : 'private' }
SpTreePresenterTest >> treeExpandingRoots: aBoolean [

	| tree |
	tree := SpTreePresenter new
		        roots: #( #a #b #c );
		        children: [ :each | each = #a ifTrue: [ #( #x #y ) ] ifFalse: [ #(  ) ] ];
		        yourself.
	aBoolean ifTrue: [ tree expandRoots ].
	^ tree
]
