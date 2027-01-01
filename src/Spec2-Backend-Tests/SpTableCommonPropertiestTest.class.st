Class {
	#name : 'SpTableCommonPropertiestTest',
	#superclass : 'SpAbstractListCommonPropertiestTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpTableCommonPropertiestTest >> classToTest [
	^ SpTablePresenter
]

{ #category : 'initialization' }
SpTableCommonPropertiestTest >> initializeTestedInstance [

	super initializeTestedInstance.
	presenter addColumn: (SpStringTableColumn title: 'Number' evaluated: #yourself).
	
	"Hide headers. We will try to click the first element, and the header is an extra element."
	presenter hideColumnHeaders.
]

{ #category : 'tests' }
SpTableCommonPropertiestTest >> testAddColumnInPresenterAddsItToWidget [

	| newColumn |
	newColumn := SpStringTableColumn title: 'Hex' evaluated: #hex.
	self presenter addColumn: newColumn.

	self assert: (backendForTest columnTitlesOf: self adapter) last equals: newColumn title
]

{ #category : 'tests' }
SpTableCommonPropertiestTest >> testEllipsizedColumnShowsATextThatFitsWhole [

	| textThatFits narrowWindow |
	textThatFits := 'Short'.
	narrowWindow := 150 @ 300.
	presenter
		columns: { (SpStringTableColumn title: 'Text' evaluated: #yourself) beEllipsized };
		items: { textThatFits }.
	self openInstance.

	self window resize: narrowWindow.
	backendForTest layOutWindowOf: self.

	self assert: (backendForTest textsInFirstRowOf: self adapter) first equals: textThatFits
]

{ #category : 'tests' }
SpTableCommonPropertiestTest >> testEllipsizedColumnShowsMoreOfItsTextInAWiderWindow [

	| textThatNeverFits windowHeight windowWidths shownTexts |
	textThatNeverFits := String streamContents: [ :stream | 20 timesRepeat: [ stream nextPutAll: 'a text too long for any window ' ] ].
	windowHeight := 300.
	windowWidths := #( 150 300 500 ).
	presenter
		columns: { (SpStringTableColumn title: 'Text' evaluated: #yourself) beEllipsized };
		items: { textThatNeverFits }.
	self openInstance.

	shownTexts := windowWidths collect: [ :width | self textShownInWindowOf: width @ windowHeight ].

	shownTexts overlappingPairsDo: [ :narrower :wider | self assert: wider size > narrower size ]
]

{ #category : 'tests' }
SpTableCommonPropertiestTest >> testEllipsizedColumnTooNarrowShowsTheBeginningOfItsTextAndAnEllipsis [

	| textThatNeverFits ellipsis windowHeight windowWidths |
	textThatNeverFits := String streamContents: [ :stream | 20 timesRepeat: [ stream nextPutAll: 'a text too long for any window ' ] ].
	ellipsis := '...'.
	windowHeight := 300.
	windowWidths := #( 150 300 500 ).
	presenter
		columns: { (SpStringTableColumn title: 'Text' evaluated: #yourself) beEllipsized };
		items: { textThatNeverFits }.
	self openInstance.

	windowWidths do: [ :width |
		| shownText |
		shownText := self textShownInWindowOf: width @ windowHeight.
		self assert: (shownText endsWith: ellipsis).
		self assert: (textThatNeverFits beginsWith: (shownText allButLast: ellipsis size)) ]
]

{ #category : 'tests' }
SpTableCommonPropertiestTest >> testHasKeyboardFocusAfterTakingIt [

	self openInstance.

	presenter takeKeyboardFocus.

	self assert: presenter hasKeyboardFocus
]

{ #category : 'tests' }
SpTableCommonPropertiestTest >> testHideColumnHeadersInPresenterHidesThemInWidget [

	self presenter hideColumnHeaders.
	
	self deny: self adapter isShowColumnHeaders  
]

{ #category : 'tests' }
SpTableCommonPropertiestTest >> testListWithoutColumnsHasSingleColumn [

	self assert: self adapter columns size equals: 1
]

{ #category : 'tests' }
SpTableCommonPropertiestTest >> testShowColumnHeadersInPresenterShowsThemInWidget [

	SystemVersion current major = 7
		ifTrue: [
			"Test failing in Pharo7 due to a bug in FastTable"
			^ self skip ].

	self presenter showColumnHeaders.
	
	self assert: self adapter isShowColumnHeaders
]

{ #category : 'helpers' }
SpTableCommonPropertiestTest >> textShownInWindowOf: anExtent [

	self window resize: anExtent.
	backendForTest layOutWindowOf: self.
	^ (backendForTest textsInFirstRowOf: self adapter) first
]
