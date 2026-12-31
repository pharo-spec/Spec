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
SpMorphicListViewAdapterMissingMethodsTest >> testTreeListViewHeaderTitleChangeUpdatesDrawnHeaderAndVisibility [

	| treeListView window widget headerRow |
	treeListView := SpTreeListViewPresenter new
		roots: #('a' 'b');
		children: [ :x | #() ];
		yourself.

	window := treeListView open.
	[
		widget := treeListView adapter widget.
		window adapter widget imageForm.
		self deny: widget isShowColumnHeaders.
		self assert: (widget container submorphs noneSatisfy: [ :m | m class = FTTableHeaderRowMorph ]).

		"Setting a title after opening shows the header with the drawn title"
		treeListView headerTitle: 'Old'.
		window adapter widget imageForm.
		self assert: widget isShowColumnHeaders.
		headerRow := widget container submorphs detect: [ :m | m class = FTTableHeaderRowMorph ].
		self assert: (headerRow submorphs first submorphs first contents) equals: 'Old'.

		"Updating the title redraws the header with the new title"
		treeListView headerTitle: 'New'.
		window adapter widget imageForm.
		self assert: widget isShowColumnHeaders.
		headerRow := widget container submorphs detect: [ :m | m class = FTTableHeaderRowMorph ].
		self assert: (headerRow submorphs first submorphs first contents) equals: 'New'.

		"Setting the title to nil hides the header again"
		treeListView headerTitle: nil.
		window adapter widget imageForm.
		self deny: widget isShowColumnHeaders.
		self assert: (widget container submorphs noneSatisfy: [ :m | m class = FTTableHeaderRowMorph ]) ]
		ensure: [ window close ]
]
