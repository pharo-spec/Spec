Class {
	#name : 'SpVerticalBoxLayoutAdapterTest',
	#superclass : 'SpBoxLayoutAdapterTest',
	#category : 'Spec2-Backend-Tests-Layout',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Layout'
}

{ #category : 'helpers' }
SpVerticalBoxLayoutAdapterTest >> layOutWindow [

	backendForTest layOutWindowOf: self
]

{ #category : 'accessing' }
SpVerticalBoxLayoutAdapterTest >> newLayout [

	^ SpBoxLayout newTopToBottom
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testAdapterHeightIsHeightOfSingleElementAndBorderWhenItHasABorder [

	| iconBarLayout iconBar layoutWidget borderWidth |
	borderWidth := 5.
	iconBarLayout := self newLayout
		borderWidth: borderWidth;
		yourself.
	self add16By16ImageTo: iconBarLayout.
	iconBar := SpPresenter new
		layout: iconBarLayout;
		yourself.
	layout
		vAlignCenter;
		hAlignCenter;
		add: iconBar expand: false.
	self openInstance.
	
	layoutWidget := iconBar adapter widget.
	layoutWidget borderColor: Color white. "In case the reader wants to inspect the result."
	self assert: layoutWidget width equals: borderWidth + 16 + borderWidth.
	self assert: layoutWidget height equals: borderWidth + 16 + borderWidth
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testAdapterHeightIsHeightOfSingleElementAndBorderWhenItHasSpacing [

	| iconBarLayout iconBar layoutWidget borderWidth |
	borderWidth := 5.
	iconBarLayout := self newLayout
		borderWidth: borderWidth;
		spacing: 10;
		yourself.
	self add16By16ImageTo: iconBarLayout.
	iconBar := SpPresenter new
		layout: iconBarLayout;
		yourself.
	layout
		vAlignCenter;
		hAlignCenter;
		add: iconBar expand: false.
	self openInstance.
	
	layoutWidget := iconBar adapter widget.
	layoutWidget borderColor: Color white. "In case the reader wants to inspect the result."
	self assert: layoutWidget width equals: borderWidth + 16 + borderWidth.
	self assert: layoutWidget height equals: borderWidth + 16 + borderWidth
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testAdapterHeightIsSumOfElementHeightsAndBorderWhenItHasABorder [

	| iconBarLayout iconBar layoutWidget borderWidth numberOfNestedImages |
	borderWidth := 5.
	iconBarLayout := self newLayout
		borderWidth: borderWidth;
		yourself.
	numberOfNestedImages := 3.
	1 to: numberOfNestedImages do: [ :index | self add16By16ImageTo: iconBarLayout ].
	iconBar := SpPresenter new
		layout: iconBarLayout;
		yourself.
	layout
		vAlignCenter;
		hAlignCenter;
		add: iconBar expand: false.
	self openInstance.
	
	layoutWidget := iconBar adapter widget.
	layoutWidget borderColor: Color white. "In case the reader wants to inspect the result."
	self assert: layoutWidget height equals: borderWidth + (numberOfNestedImages * 16) + borderWidth.
	self assert: layoutWidget width equals: borderWidth + 16 + borderWidth
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testAdapterHeightIsSumOfElementWidthsAndBorderAndSpacingWhenItHasSpacing [

	| iconBarLayout iconBar layoutWidget borderWidth numberOfNestedImages spacing |
	borderWidth := 5.
	spacing := 10.
	iconBarLayout := self newLayout
		borderWidth: borderWidth;
		spacing: spacing;
		yourself.
	numberOfNestedImages := 3.
	1 to: numberOfNestedImages do: [ :index | self add16By16ImageTo: iconBarLayout ].
	iconBar := SpPresenter new
		layout: iconBarLayout;
		yourself.
	layout
		vAlignCenter;
		hAlignCenter;
		add: iconBar expand: false.
	self openInstance.
	
	layoutWidget := iconBar adapter widget.
	layoutWidget borderColor: Color white. "In case the reader wants to inspect the result."
	self assert: layoutWidget width equals: borderWidth + 16 + borderWidth.
	self assert: layoutWidget height equals: borderWidth + (numberOfNestedImages * 16) + borderWidth + ((numberOfNestedImages - 1) * spacing).
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testAddingElementsToFixedHeightLayoutDoesNotImpactTheHeightOfTheAdapter [

	| firstButton secondButton nestedLayout nestedPresenter layoutWidget fixedHeight |
	fixedHeight := 250.
	firstButton := SpButtonPresenter new.
	secondButton := SpButtonPresenter new.
	nestedPresenter := presenter newPresenter.
	nestedLayout := self newLayout.
	nestedPresenter layout: nestedLayout.
	layout add: nestedPresenter height: fixedHeight.
	self openInstance.
	layoutWidget := nestedLayout adapter widget.
	self assert: layoutWidget height equals: fixedHeight.

	nestedLayout add: firstButton.
	self assert: layoutWidget height equals: fixedHeight.

	nestedLayout add: secondButton.
	self assert: layoutWidget height equals: fixedHeight.

	nestedLayout remove: secondButton.
	self assert: layoutWidget height equals: fixedHeight.

	nestedLayout add: secondButton.
	self assert: layoutWidget height equals: fixedHeight.

	nestedLayout remove: firstButton.
	self assert: layoutWidget height equals: fixedHeight.

	nestedLayout remove: secondButton.
	self assert: layoutWidget height equals: fixedHeight
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testEmptyWrappingLabelIsAsHighAsALine [

	| label heightWhenEmpty |
	label := SpLabelPresenter new
		         beWrap;
		         yourself.
	layout add: label expand: false.
	self openInstance.
	self layOutWindow.
	heightWhenEmpty := (backendForTest boundsOf: label adapter) height.

	label label: 'Text'.
	self layOutWindow.

	self assert: heightWhenEmpty equals: (backendForTest boundsOf: label adapter) height
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testNestedRowIsAsHighAsTheLinesOfItsWrappingLabel [
	"The button is lower than the label: it must not give its height to the row."

	| label row |
	label := SpLabelPresenter new
		         label: self textThatNeverFits;
		         beWrap;
		         yourself.
	row := SpBoxLayout newLeftToRight
		       add: label;
		       add: SpButtonPresenter new expand: false;
		       yourself.
	layout add: row expand: false.
	self openInstance.
	self layOutWindow.

	self assert: label adapter numberOfLines > 1.
	self assert: (backendForTest boundsOf: row adapter) bottom >= (backendForTest textBottomShownByLabel: label adapter)
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testWrappingLabelInNestedRowKeepsTheElementBelowNextToIt [
	"As message dialogs lay out their icon and message: the wrapping label is in a left-to-right row, and that row does not expand."

	| row label below |
	label := SpLabelPresenter new
		         label: 'A long label that cannot fit on one line in a narrow window';
		         beWrap;
		         yourself.
	below := SpButtonPresenter new
		         label: 'Below';
		         yourself.
	row := SpBoxLayout newLeftToRight
		       add: (presenter newImage image: (presenter iconNamed: 'box')) expand: false;
		       add: label expand: true;
		       yourself.
	layout
		add: row expand: false;
		add: below expand: false.
	self openInstance.

	self window resize: 150 @ 300.
	self layOutWindow.
	self assert: label adapter numberOfLines > 1.
	self assert: (backendForTest boundsOf: below adapter) top >= (backendForTest boundsOf: row adapter) bottom
]

{ #category : 'tests' }
SpVerticalBoxLayoutAdapterTest >> testWrappingLabelKeepsTheElementBelowNextToItWhenResized [

	| label below narrowTop |
	label := SpLabelPresenter new
		         label: 'A long label that cannot fit on one line in a narrow window';
		         beWrap;
		         yourself.
	below := SpButtonPresenter new
		         label: 'Below';
		         yourself.
	layout
		add: label expand: false;
		add: below expand: false.
	self openInstance.

	"Narrower: the label takes more lines, the button must not overlap it"
	self window resize: 150 @ 300.
	self layOutWindow.
	self assert: label adapter numberOfLines > 1.
	narrowTop := (backendForTest boundsOf: below adapter) top.
	self assert: narrowTop >= (backendForTest boundsOf: label adapter) bottom.

	"Wider: the label takes one line, the button must not stay where the lines ended"
	self window resize: 700 @ 300.
	self layOutWindow.
	self assert: label adapter numberOfLines equals: 1.
	self assert: (backendForTest boundsOf: below adapter) top >= (backendForTest boundsOf: label adapter) bottom.
	self assert: (backendForTest boundsOf: below adapter) top < narrowTop
]
