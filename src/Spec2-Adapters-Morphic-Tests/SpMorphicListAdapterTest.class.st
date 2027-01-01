Class {
	#name : 'SpMorphicListAdapterTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'presenter'
	],
	#category : 'Spec2-Adapters-Morphic-Tests',
	#package : 'Spec2-Adapters-Morphic-Tests'
}

{ #category : 'private' }
SpMorphicListAdapterTest >> configureList: aNumber [

	presenter := SpListPresenter new
		items: (1 to: aNumber);
		yourself.

]

{ #category : 'private' }
SpMorphicListAdapterTest >> drawnCell [
	"Draw the list as it is now, and answer the cell of its first visible row."

	| container |
	presenter adapter widget imageForm; fullBounds.
	container := presenter adapter widget container.
	^ (container exposedRows at: container firstVisibleRowIndex) submorphs first
]

{ #category : 'private' }
SpMorphicListAdapterTest >> drawnText [

	^ self drawnCell submorphs last
]

{ #category : 'private' }
SpMorphicListAdapterTest >> openList: aNumber [

	self configureList: aNumber.
	presenter build extent: 300 @ 200.
	self drawnCell
]

{ #category : 'running' }
SpMorphicListAdapterTest >> tearDown [

	presenter delete.
	super tearDown.
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeDisplayAlignmentOfOpenList [

	self openList: 3.
	self assert: self drawnText isLeftAligned.

	presenter displayAlignment: [ :item | SpColumnAlignment right ].
	self deny: self drawnText isLeftAligned
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeDisplayColorsOfOpenList [

	self openList: 3.
	presenter displayColor: [ :item | Color red ].
	self assert: self drawnText color equals: Color red.

	presenter displayBackgroundColor: [ :item | Color yellow ].
	self assert: self drawnCell color equals: Color yellow
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeDisplayEmphasisOfOpenList [

	self openList: 3.
	self assert: self drawnText emphasis equals: 0.

	presenter displayBold: [ :item | true ].
	self assert: self drawnText emphasis equals: TextEmphasis bold emphasisCode.

	presenter displayBold: [ :item | false ].
	self assert: self drawnText emphasis equals: 0.

	presenter displayItalic: [ :item | true ].
	self assert: self drawnText emphasis equals: TextEmphasis italic emphasisCode.

	presenter displayItalic: nil.
	presenter displayUnderline: [ :item | true ].
	self assert: self drawnText emphasis equals: TextEmphasis underlined emphasisCode.

	presenter displayUnderline: nil.
	presenter displayStrikethrough: [ :item | true ].
	self assert: self drawnText emphasis equals: TextEmphasis struckOut emphasisCode
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeDisplayIconOfOpenList [

	| icon |
	self openList: 3.
	self assert: self drawnCell submorphs size equals: 1.

	icon := presenter iconNamed: #smallOk.
	presenter displayIcon: [ :item | icon ].
	self assert: self drawnCell submorphs size equals: 2.
	self assert: self drawnCell submorphs first form equals: icon
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeDisplayKeepsScrollPosition [

	| firstRow |
	self openList: 100.
	presenter scrollToIndex: 50.
	self drawnCell.
	firstRow := presenter adapter widget firstVisibleRowIndex.
	self assert: firstRow > 1.

	presenter display: [ :item | 'item ', item asString ].
	self assert: self drawnText contents asString equals: 'item ', firstRow asString.

	"a selected item out of sight does not move the list either"
	presenter selectIndex: 1.
	presenter display: [ :item | 'row ', item asString ].
	self assert: self drawnText contents asString equals: 'row ', firstRow asString
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeDisplayKeepsSearch [

	self openList: 12.
	presenter adapter type: '1'.
	self assert: presenter adapter widget highlightedIndexes equals: #( 1 10 11 12 ).

	presenter display: [ :item | 'item ', item asString ].
	self assert: presenter adapter widget highlightedIndexes equals: #( 1 10 11 12 )
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeDisplayKeepsSelection [

	self openList: 3.
	presenter beMultipleSelection.
	presenter selectIndexes: #( 1 3 ).
	presenter display: [ :item | 'item ', item asString ].

	self assertCollection: presenter selectedItems hasSameElements: #( 1 3 ).
	self assertCollection: presenter adapter selectedIndexes hasSameElements: #( 1 3 )
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeDisplayOfOpenList [

	self openList: 3.
	presenter display: [ :item | 'item ', item asString ].
	self assert: self drawnText contents asString equals: 'item 1'.

	presenter items: #( 4 5 ).
	self assert: self drawnText contents asString equals: 'item 4'
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeToMultipleSelectionOfOpenList [

	self openList: 3.
	self deny: presenter adapter widget isMultipleSelection.

	presenter beMultipleSelection.
	self assert: presenter adapter widget isMultipleSelection.

	presenter adapter widget selectIndexes: #( 1 2 ).
	self assertCollection: presenter selectedItems hasSameElements: #( 1 2 )
]

{ #category : 'tests - open list' }
SpMorphicListAdapterTest >> testChangeToSingleSelectionOfOpenListUnselectsAll [
	"A new selection mode starts without any selected item, and the widget shows it."

	self configureList: 3.
	presenter beMultipleSelection.
	presenter open.
	presenter selectIndexes: #( 1 2 ).

	presenter beSingleSelection.
	self deny: presenter adapter widget isMultipleSelection.
	self assertEmpty: presenter selectedItems.
	self assertEmpty: presenter adapter selectedIndexes
]

{ #category : 'tests' }
SpMorphicListAdapterTest >> testScrollToIndexInvisibleScrollbars [

	self configureList: 5.
	presenter open.
	presenter scrollToIndex: 100.
	self 
		assert: presenter scrollIndex
		equals: 1.
]

{ #category : 'tests' }
SpMorphicListAdapterTest >> testScrollToIndexVisibleScrollbars [

	self configureList: 100.
	presenter 
		open;
		withWindowDo: [ : w | w resize: (200 @ 400) ].
	self 
		assert: presenter scrollIndex
		equals: 1.
	
	presenter scrollToIndex: 50.
	
	self 
		assert: presenter scrollIndex > 1
		description: 'For now we only check if the scroller worked, the CI returns 39 but running the test interactively returns 38 without loading preferences'
]
