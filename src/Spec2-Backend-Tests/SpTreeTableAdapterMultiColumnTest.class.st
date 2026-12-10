Class {
	#name : 'SpTreeTableAdapterMultiColumnTest',
	#superclass : 'SpAbstractTreeTableAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'initialization' }
SpTreeTableAdapterMultiColumnTest >> initializeTestedInstance [
	super initializeTestedInstance.
	presenter addColumn: (SpImageTableColumn title: 'Icon' evaluated: [ :x | self iconNamed: #add ])
]

{ #category : 'tests' }
SpTreeTableAdapterMultiColumnTest >> testAddingColumnUpdatesWidget [

	self presenter addColumn: (SpStringTableColumn title: 'Value' evaluated: #printString).
	
	self assert: self adapter columnCount equals: 3
]

{ #category : 'tests' }
SpTreeTableAdapterMultiColumnTest >> testEllipsizedColumnInACompositeColumnShowsATextThatFitsWhole [

	| textThatFits narrowWindow |
	textThatFits := 'Short'.
	narrowWindow := 150 @ 300.
	presenter
		columns: { (SpCompositeTableColumn new
			 addColumn: (SpImageTableColumn evaluated: [ :each | self iconNamed: #add ]);
			 addColumn: (SpStringTableColumn evaluated: #yourself) beEllipsized;
			 yourself) };
		children: [ :each | #(  ) ];
		roots: { textThatFits }.
	self openInstance.

	self window resize: narrowWindow.
	backendForTest layOutWindowOf: self.

	self assert: (backendForTest textsInFirstRowOf: self adapter) first equals: textThatFits
]

{ #category : 'tests' }
SpTreeTableAdapterMultiColumnTest >> testEllipsizedColumnInACompositeColumnShowsMoreOfItsTextInAWiderWindow [

	| textThatNeverFits windowHeight windowWidths shownTexts |
	textThatNeverFits := String streamContents: [ :stream | 20 timesRepeat: [ stream nextPutAll: 'a text too long for any window ' ] ].
	windowHeight := 300.
	windowWidths := #( 150 300 500 ).
	presenter
		columns: { (SpCompositeTableColumn new
			 addColumn: (SpImageTableColumn evaluated: [ :each | self iconNamed: #add ]);
			 addColumn: (SpStringTableColumn evaluated: #yourself) beEllipsized;
			 yourself) };
		children: [ :each | #(  ) ];
		roots: { textThatNeverFits }.
	self openInstance.

	shownTexts := windowWidths collect: [ :width | self textShownInWindowOf: width @ windowHeight ].

	shownTexts overlappingPairsDo: [ :narrower :wider | self assert: wider size > narrower size ]
]

{ #category : 'tests' }
SpTreeTableAdapterMultiColumnTest >> testEllipsizedColumnInACompositeColumnTooNarrowShowsTheBeginningOfItsTextAndAnEllipsis [

	| textThatNeverFits ellipsis windowHeight windowWidths |
	textThatNeverFits := String streamContents: [ :stream | 20 timesRepeat: [ stream nextPutAll: 'a text too long for any window ' ] ].
	ellipsis := '...'.
	windowHeight := 300.
	windowWidths := #( 150 300 500 ).
	presenter
		columns: { (SpCompositeTableColumn new
			 addColumn: (SpImageTableColumn evaluated: [ :each | self iconNamed: #add ]);
			 addColumn: (SpStringTableColumn evaluated: #yourself) beEllipsized;
			 yourself) };
		children: [ :each | #(  ) ];
		roots: { textThatNeverFits }.
	self openInstance.

	windowWidths do: [ :width |
		| shownText |
		shownText := self textShownInWindowOf: width @ windowHeight.
		self assert: (shownText endsWith: ellipsis).
		self assert: (textThatNeverFits beginsWith: (shownText allButLast: ellipsis size)) ]
]

{ #category : 'tests' }
SpTreeTableAdapterMultiColumnTest >> testEllipsizedColumnsInACompositeColumnTakeTheWidthOfTheirTexts [

	| shortText longText wideWindow narrowWindow texts |
	shortText := 'A'.
	longText := 'A text that needs more than half of a wide window to be shown whole, but fits in all of it'.
	wideWindow := 800 @ 300.
	narrowWindow := 150 @ 300.
	presenter
		columns: { (SpCompositeTableColumn new
			 addColumn: (SpImageTableColumn evaluated: [ :each | self iconNamed: #add ]);
			 addColumn: (SpStringTableColumn evaluated: [ :each | shortText ]) beEllipsized;
			 addColumn: (SpStringTableColumn evaluated: #yourself) beEllipsized;
			 yourself) };
		children: [ :each | #(  ) ];
		roots: { longText }.
	self openInstance.

	self window resize: wideWindow.
	backendForTest layOutWindowOf: self.
	self assert: (backendForTest textsInFirstRowOf: self adapter) equals: {
		shortText.
		longText }.

	self window resize: narrowWindow.
	backendForTest layOutWindowOf: self.
	texts := backendForTest textsInFirstRowOf: self adapter.
	self assert: texts first equals: shortText.
	self assert: (texts second endsWith: '...')
]

{ #category : 'helpers' }
SpTreeTableAdapterMultiColumnTest >> textShownInWindowOf: anExtent [

	self window resize: anExtent.
	backendForTest layOutWindowOf: self.
	^ (backendForTest textsInFirstRowOf: self adapter) first
]
