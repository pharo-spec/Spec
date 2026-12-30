Class {
	#name : 'SpMorphicListViewAdapterMissingMethodsTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'tests' }
SpMorphicListViewAdapterMissingMethodsTest >> testColumnViewSelectedRowPresenterReturnsSelectedPresenter [

	| columnView window rowPresenter |
	columnView := SpColumnViewPresenter new
		addColumn: (SpColumnViewColumn new
			title: 'Col';
			setup: [ :p | p newLabel ];
			bind: [ :p :item | p label: item ];
			yourself);
		items: #('one' 'two');
		yourself.

	window := columnView open.
	[
		window adapter widget imageForm.
		columnView selectIndex: 2.
		rowPresenter := columnView selectedRowPresenter.
		self assert: rowPresenter isNotNil.
		self assert: rowPresenter label equals: 'two' ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicListViewAdapterMissingMethodsTest >> testTreeListViewHeaderTitleChangeDoesNotSignalDNU [

	| treeListView window |
	treeListView := SpTreeListViewPresenter new
		roots: #('a' 'b');
		children: [ :x | #() ];
		headerTitle: 'Old';
		yourself.

	window := treeListView open.
	[
		treeListView headerTitle: 'New'.
		self assert: treeListView adapter widget columns first model title equals: 'New' ]
		ensure: [ window close ]
]
