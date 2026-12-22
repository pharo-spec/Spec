Class {
	#name : 'SpMorphicTableCellBuilderTest',
	#superclass : 'SpBaseTest',
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'helpers' }
SpMorphicTableCellBuilderTest >> emphasisShownBy: aPresenter [

	| window |
	window := aPresenter open.
	^ [
		  | row |
		  aPresenter adapter widget imageForm.
		  row := aPresenter adapter widget container exposedRows at: 1.
		  (row allMorphs detect: [ :each | each isKindOf: StringMorph ]) emphasis ] ensure: [ window close ]
]

{ #category : 'helpers' }
SpMorphicTableCellBuilderTest >> tableWithColumn: aTableColumn [

	^ SpTablePresenter new
		  addColumn: aTableColumn;
		  items: #( 'item' );
		  yourself
]

{ #category : 'tests' }
SpMorphicTableCellBuilderTest >> testDisplayStrikethrough [

	| table |
	table := self tableWithColumn: ((SpStringTableColumn evaluated: #yourself)
			          displayStrikethrough: [ true ];
			          yourself).
	self assert: (self emphasisShownBy: table) equals: TextEmphasis struckOut emphasisCode
]

{ #category : 'tests' }
SpMorphicTableCellBuilderTest >> testDisplayStrikethroughInATree [

	| tree |
	tree := SpTreePresenter new
		        roots: #( 'item' );
		        displayStrikethrough: [ true ];
		        yourself.
	self assert: (self emphasisShownBy: tree) equals: TextEmphasis struckOut emphasisCode
]

{ #category : 'tests' }
SpMorphicTableCellBuilderTest >> testDisplayUnderline [

	| table |
	table := self tableWithColumn: ((SpStringTableColumn evaluated: #yourself)
			          displayUnderline: [ true ];
			          yourself).
	self assert: (self emphasisShownBy: table) equals: TextEmphasis underlined emphasisCode
]

{ #category : 'tests' }
SpMorphicTableCellBuilderTest >> testMorphContentIsNotConvertedToStringWhenEllipsized [

	| customMorph list window row |
	customMorph := Morph new.
	list := SpListPresenter new
		        items: { customMorph };
		        display: [ :each | each ];
		        yourself.
	window := list open.
	[
		list adapter widget imageForm.
		row := list adapter widget container exposedRows at: 1.
		self assert: (row allMorphs includes: customMorph) ] ensure: [ window close ]
]
