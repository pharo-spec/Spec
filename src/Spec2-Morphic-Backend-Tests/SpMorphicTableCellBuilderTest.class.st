Class {
	#name : 'SpMorphicTableCellBuilderTest',
	#superclass : 'SpBaseTest',
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'helpers' }
SpMorphicTableCellBuilderTest >> emphasisShownBy: aPresenter [

	| widget row |
	widget := aPresenter build.
	widget extent: 300 @ 200.
	widget imageForm.
	row := widget container exposedRows at: 1.
	^ (row allMorphs detect: [ :each | each isKindOf: StringMorph ]) emphasis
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

	| customMorph list widget row |
	customMorph := Morph new.
	list := SpListPresenter new
		        items: { customMorph };
		        display: [ :each | each ];
		        yourself.
	widget := list build.
	widget extent: 300 @ 200.
	widget imageForm.
	row := widget container exposedRows at: 1.
	self assert: (row allMorphs includes: customMorph)
]
