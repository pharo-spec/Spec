"
I test the adapter that each backend has for a label.
"
Class {
	#name : 'SpLabelAdapterTest',
	#superclass : 'SpAbstractWidgetAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpLabelAdapterTest >> classToTest [
	^ SpLabelPresenter
]

{ #category : 'tests' }
SpLabelAdapterTest >> testBackgroundColorChangesColor [
	"test this issue: https://github.com/pharo-spec/Spec/issues/1524"
	
	presenter label: 'Test'.
	presenter displayBackgroundColor: [ Color green ].
	self openInstance.
	self assert: self adapter backgroundColor equals: Color green
]

{ #category : 'tests' }
SpLabelAdapterTest >> testBeEllipsizedAfterOpeningEllipsizesTheLabel [

	| narrowWindow |
	narrowWindow := 150 @ 300.
	presenter label: self textThatNeverFits.
	self openInstance.
	self window resize: narrowWindow.
	backendForTest layOutWindowOf: self.
	self assert: (backendForTest textShownByLabel: self adapter) equals: self textThatNeverFits.

	presenter beEllipsized.
	backendForTest layOutWindowOf: self.

	self assert: ((backendForTest textShownByLabel: self adapter) endsWith: '...')
]

{ #category : 'tests' }
SpLabelAdapterTest >> testBeNotEllipsizedAfterOpeningShowsTheWholeText [

	presenter
		label: self textThatNeverFits;
		beEllipsized.
	self openInstance.
	backendForTest layOutWindowOf: self.
	self assert: ((backendForTest textShownByLabel: self adapter) endsWith: '...').

	presenter beNotEllipsized.
	backendForTest layOutWindowOf: self.

	self assert: (backendForTest textShownByLabel: self adapter) equals: self textThatNeverFits
]

{ #category : 'tests' }
SpLabelAdapterTest >> testBeNotWrapAfterOpeningShowsOneLine [

	presenter
		label: 'A long label that cannot fit on one line in a narrow window';
		beWrap.
	self openInstance.
	
	self window resize: 150 @ 300.

	presenter beNotWrap.

	self assert: self adapter numberOfLines equals: 1
]

{ #category : 'tests' }
SpLabelAdapterTest >> testBeWrapAfterOpeningShowsSeveralLines [

	presenter label: 'A long label that cannot fit on one line in a narrow window'.
	self openInstance.
	self window resize: 150 @ 300.
	self assert: self adapter numberOfLines equals: 1.

	presenter beWrap.

	self assert: self adapter numberOfLines > 1
]

{ #category : 'tests' }
SpLabelAdapterTest >> testChangingHelpAfterOpeningAffectsTheWidget [

	self adapter.
	presenter help: 'ALabel'.
	self assert: self adapter helpText equals: 'ALabel'
]

{ #category : 'tests' }
SpLabelAdapterTest >> testChangingHelpOfWrappingLabelAfterOpeningAffectsTheWidget [

	presenter beWrap.
	self adapter.
	presenter help: 'ALabel'.
	self assert: self adapter helpText equals: 'ALabel'
]

{ #category : 'tests' }
SpLabelAdapterTest >> testChangingTheLabelOfAnEllipsizedLabelShowsTheNewOne [

	presenter
		label: 'Short';
		beEllipsized.
	self openInstance.

	presenter label: 'Other'.
	backendForTest layOutWindowOf: self.

	self assert: (backendForTest textShownByLabel: self adapter) equals: 'Other'
]

{ #category : 'tests' }
SpLabelAdapterTest >> testChangingTheLabelOfAnEllipsizedLabelToATextTooLongEllipsizesIt [

	| textThatFits narrowWindow |
	textThatFits := 'Short'.
	narrowWindow := 150 @ 300.
	presenter
		label: textThatFits;
		beEllipsized.
	self openInstance.
	self window resize: narrowWindow.
	backendForTest layOutWindowOf: self.
	self assert: (backendForTest textShownByLabel: self adapter) equals: textThatFits.

	presenter label: self textThatNeverFits.
	backendForTest layOutWindowOf: self.

	self assert: ((backendForTest textShownByLabel: self adapter) endsWith: '...')
]

{ #category : 'tests' }
SpLabelAdapterTest >> testEachMouseHandlerSetAfterOpeningIsCalledOnceByAClick [

	| callsOfFirst callsOfSecond |
	callsOfFirst := 0.
	callsOfSecond := 0.
	presenter label: 'Click me'.
	self openInstance.

	presenter eventHandler
		whenMouseDownDo: [ :event | callsOfFirst := callsOfFirst + 1 ];
		whenMouseDownDo: [ :event | callsOfSecond := callsOfSecond + 1 ].
	self emulateLeftClick.

	self assert: callsOfFirst equals: 1.
	self assert: callsOfSecond equals: 1
]

{ #category : 'tests' }
SpLabelAdapterTest >> testEllipsizedLabelShowsMoreOfItsTextInAWiderWindow [

	| windowHeight windowWidths shownTexts |
	windowHeight := 300.
	windowWidths := #( 150 300 500 ).
	presenter
		label: self textThatNeverFits;
		beEllipsized.
	self openInstance.

	shownTexts := windowWidths collect: [ :width | self textShownInWindowOf: width @ windowHeight ].

	shownTexts overlappingPairsDo: [ :narrower :wider | self assert: wider size > narrower size ]
]

{ #category : 'tests' }
SpLabelAdapterTest >> testEllipsizedLabelThatFitsIsShownWhole [

	| textThatFits narrowWindow |
	textThatFits := 'Short'.
	narrowWindow := 150 @ 300.
	presenter
		label: textThatFits;
		beEllipsized.
	self openInstance.

	self window resize: narrowWindow.
	backendForTest layOutWindowOf: self.

	self assert: (backendForTest textShownByLabel: self adapter) equals: textThatFits
]

{ #category : 'tests' }
SpLabelAdapterTest >> testEllipsizedLabelTooLongShowsItsBeginningAndAnEllipsis [

	| ellipsis windowHeight windowWidths |
	ellipsis := '...'.
	windowHeight := 300.
	windowWidths := #( 150 300 500 ).
	presenter
		label: self textThatNeverFits;
		beEllipsized.
	self openInstance.

	windowWidths do: [ :width |
		| shownText |
		shownText := self textShownInWindowOf: width @ windowHeight.
		self assert: (shownText endsWith: ellipsis).
		self assert: (self textThatNeverFits beginsWith: (shownText allButLast: ellipsis size)) ]
]

{ #category : 'tests' }
SpLabelAdapterTest >> testMouseHandlerSetBeforeOpeningIsCalledByAClick [

	| calls |
	calls := 0.
	presenter label: 'Click me'.
	presenter eventHandler whenMouseDownDo: [ :event | calls := calls + 1 ].

	self emulateLeftClick.

	self assert: calls equals: 1
]

{ #category : 'tests' }
SpLabelAdapterTest >> testSetLabelInPresenterAffectsWidget [
	presenter label: 'something'.
	self assert: self adapter label equals: 'something'
]

{ #category : 'tests' }
SpLabelAdapterTest >> testSetLabelInWrappingPresenterAffectsWidget [

	presenter beWrap.
	presenter label: 'something'.
	self assert: self adapter label equals: 'something'
]

{ #category : 'tests' }
SpLabelAdapterTest >> testShowContextMenuShowsTheMenu [

	| menu |
	presenter contextMenu: (menu := SpMockMenuPresenter new).
	self openInstance.

	presenter showContextMenu.

	self assert: menu shown
]

{ #category : 'tests' }
SpLabelAdapterTest >> testShowContextMenuWithoutMenuDoesNothing [

	self openInstance.

	presenter showContextMenu.

	self assert: presenter contextMenu isNil
]

{ #category : 'tests' }
SpLabelAdapterTest >> testWrappedLinesDoNotStartWithASpace [
	"The widths are close to each other, so that some lines end between a word and the space after it."

	presenter
		label: self textThatNeverFits;
		beWrap.
	self openInstance.

	150 to: 160 by: 2 do: [ :width |
		self window resize: width @ 300.
		backendForTest layOutWindowOf: self.
		(backendForTest linesShownByLabel: self adapter) do: [ :line | self deny: (line beginsWith: ' ') ] ]
]

{ #category : 'tests' }
SpLabelAdapterTest >> testWrappingLabelBreaksAWordOverAsManyLinesAsItNeeds [
	"A label that does not break the word can have two lines too: an empty one, then the one of the word. So the test compares two words."

	| linesOfTheShorterWord |
	presenter
		label: (String new: 500 withAll: $w);
		beWrap.
	linesOfTheShorterWord := self adapter numberOfLines.

	presenter label: (String new: 1000 withAll: $w).

	self assert: self adapter numberOfLines > linesOfTheShorterWord
]

{ #category : 'tests' }
SpLabelAdapterTest >> testWrappingLabelInNarrowWindowShowsSeveralLines [

	presenter
		label: 'A long label that cannot fit on one line in a narrow window';
		beWrap.
	self openInstance.
	self window resize: 150 @ 300.

	self assert: self adapter numberOfLines > 1
]

{ #category : 'helpers' }
SpLabelAdapterTest >> textShownInWindowOf: anExtent [

	self window resize: anExtent.
	backendForTest layOutWindowOf: self.
	^ backendForTest textShownByLabel: self adapter
]
