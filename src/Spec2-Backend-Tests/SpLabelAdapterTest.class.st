"
SUnit tests for MorphicLabelAdapter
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

	| textThatNeverFits narrowWindow |
	textThatNeverFits := String streamContents: [ :stream |
		                     20 timesRepeat: [ stream nextPutAll: 'a label too long for any window ' ] ].
	narrowWindow := 150 @ 300.
	presenter label: textThatNeverFits.
	self openInstance.
	self window resize: narrowWindow.
	backendForTest layOutWindowOf: self.
	self assert: (backendForTest textShownByLabel: self adapter) equals: textThatNeverFits.

	presenter beEllipsized.
	backendForTest layOutWindowOf: self.

	self assert: ((backendForTest textShownByLabel: self adapter) endsWith: '...')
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
SpLabelAdapterTest >> testEllipsizedLabelShowsMoreOfItsTextInAWiderWindow [

	| textThatNeverFits windowHeight windowWidths shownTexts |
	textThatNeverFits := String streamContents: [ :stream |
		                     20 timesRepeat: [ stream nextPutAll: 'a label too long for any window ' ] ].
	windowHeight := 300.
	windowWidths := #( 150 300 500 ).
	presenter
		label: textThatNeverFits;
		beEllipsized.
	self openInstance.

	shownTexts := windowWidths collect: [ :width |
		              self window resize: width @ windowHeight.
		              backendForTest layOutWindowOf: self.
		              backendForTest textShownByLabel: self adapter ].

	shownTexts do: [ :each |
		self assert: (each endsWith: '...').
		self assert: (textThatNeverFits beginsWith: (each allButLast: 3)) ].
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
SpLabelAdapterTest >> testWrappingLabelInNarrowWindowShowsSeveralLines [

	presenter
		label: 'A long label that cannot fit on one line in a narrow window';
		beWrap.
	self openInstance.
	self window resize: 150 @ 300.

	self assert: self adapter numberOfLines > 1
]
