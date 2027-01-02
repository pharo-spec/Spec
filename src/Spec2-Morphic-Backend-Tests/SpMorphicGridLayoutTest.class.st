Class {
	#name : 'SpMorphicGridLayoutTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'label1',
		'morph1',
		'label2',
		'morph2',
		'panel'
	],
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'accessing' }
SpMorphicGridLayoutTest >> newLayout [
	
	^ SpMorphicGridLayout new
		layout: (SpGridLayout new
			borderWidth: 0;
			columnSpacing: 0;
			rowSpacing: 0;
			columnHomogeneous: false;
			rowHomogeneous: false;
			yourself);
		yourself
]

{ #category : 'accessing' }
SpMorphicGridLayoutTest >> place: aMorph at: aPoint [ 

	aMorph 
		setProperty: #gridConstraints 
		toValue: (SpGridConstraints at: aPoint)
]

{ #category : 'accessing' }
SpMorphicGridLayoutTest >> place: aMorph at: aPoint span: spanPoint [

	aMorph 
		setProperty: #gridConstraints 
		toValue: (SpGridConstraints at: aPoint span: spanPoint)
]

{ #category : 'running' }
SpMorphicGridLayoutTest >> setUp [
	
	super setUp.
	label1 := Morph new.
	morph1 := Morph new.
	label2 := Morph new.
	morph2 := Morph new.
	
	panel := Morph new
		extent: 100@100;
		yourself.
		
	{ label1. morph1. label2. morph2 } do: [ :each |
		panel addMorphBack: each.
		self style applyTo: each ]
]

{ #category : 'accessing' }
SpMorphicGridLayoutTest >> style [ 

	^ self styleExtent: 50@20
]

{ #category : 'accessing' }
SpMorphicGridLayoutTest >> styleExtent: aPoint [
	| rootStyle |

	rootStyle := (SpStyleSTONReader fromString: ('
.application [ 
	Geometry \{ 
		#width: {1}, 
		#height: {2}, 
		#hResizing: false, 
		#vResizing: false \} ]'
	format: { aPoint x. aPoint y })).
	
	^ SpMorphStyle newStyles: rootStyle flattenClasses
]

{ #category : 'accessing' }
SpMorphicGridLayoutTest >> styleMinExtent: aPoint [
	| rootStyle |

	rootStyle := (SpStyleSTONReader fromString: ('
.application [ Geometry \{ #minWidth: {1}, #minHeight: {2} \} ]'
	format: { aPoint x. aPoint y })).
	
	^ SpMorphStyle newStyles: rootStyle flattenClasses
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testBasicLayout [
	"
	-----------
	| 50 | 50 |
	-----------
	| 50 | 50 |
	-----------
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@1.
	self place: label2 at: 1@2.
	self place: morph2 at: 2@2.
	
	layout := self newLayout.
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (0@0 corner: 50@20).
	self assert: morph1 bounds equals: (50@0 corner: 100@20).
	self assert: label2 bounds equals: (0@20 corner: 50@40).
	self assert: morph2 bounds equals: (50@20 corner: 100@40)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testBorderWidthHomogeneous [
	"
	+---+----+----+---+
	| 5 | 5  | 5  | 5 |
	+---+----+----+---+
	| 5 | 45 | 45 | 5 |
	+---+----+----+---+
	| 5 | 45 | 45 | 5 |
	+---+----+----+---+
	| 5 | 5  | 5  | 5 |
	+---+----+----+---+
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@1.
	self place: label2 at: 1@2.
	self place: morph2 at: 2@2.
	
	(layout := self newLayout) layout 
		beColumnHomogeneous;
		beRowHomogeneous;
		borderWidth: 5.
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (5@5 corner: 50@50).
	self assert: morph1 bounds equals: (50@5 corner: 95@50).
	self assert: label2 bounds equals: (5@50 corner: 50@95).
	self assert: morph2 bounds equals: (50@50 corner: 95@95)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testBorderWidthNotHomogeneous [
	"
	+---+----+----+
	| 5 | 5  | 5  |
	+---+----+----+
	| 5 | 50 | 50 |
	+---+----+----+
	| 5 | 50 | 50 | 
	+---+----+----+
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@1.
	self place: label2 at: 1@2.
	self place: morph2 at: 2@2.
	
	(layout := self newLayout) layout
		beRowNotHomogeneous; 
		beColumnNotHomogeneous;
		borderWidth: 5.
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (5@5 corner: 55@25).
	self assert: morph1 bounds equals: (55@5 corner: 105@25).
	self assert: label2 bounds equals: (5@25 corner: 55@45).
	self assert: morph2 bounds equals: (55@25 corner: 105@45)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testColumnHomogeneousDiferentRowsAndColumns [
	"Each element in a different row and column
	
	-------------------------
	| 100 |     |     |     |
	-------------------------
	|     | 100 |     |     |
	-------------------------
	|     |     | 100 |     |
	-------------------------
	|     |     |     | 100 |
	-------------------------	
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@2.
	self place: label2 at: 3@3.
	self place: morph2 at: 4@4.
			
	layout := self newLayout.
	layout layout beColumnHomogeneous.
	"make one column width to 100 (it should force all columns to 100, instead 25)"
	(self styleMinExtent: 100@20) applyTo: label2.
	
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (0@0 corner: 100@20).
	self assert: morph1 bounds equals: (100@20 corner: 200@40).	
	self assert: label2 bounds equals: (200@40 corner: 300@60).
	self assert: morph2 bounds equals: (300@60 corner: 400@80)

]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testColumnNotHomogeneousDiferentRowsAndColumns [
	"Each element in a different row and column
	
	-------------------------
	| 30  |     |     |     |
	-------------------------
	|     | 40  |     |     |
	-------------------------
	|     |     | 50  |     |
	-------------------------
	|     |     |     | 60  |
	-------------------------	
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@2.
	self place: label2 at: 3@3.
	self place: morph2 at: 4@4.
	
	layout := self newLayout.
	layout layout beColumnNotHomogeneous.
	"make columns differ, to make each column different"
	(self styleExtent: 30@20) applyTo: label1.
	(self styleExtent: 40@20) applyTo: morph1.
	(self styleExtent: 50@20) applyTo: label2.
	(self styleExtent: 60@20) applyTo: morph2.
	
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (0@0 corner: 30@20).
	self assert: morph1 bounds equals: (30@20 corner: 70@40).	
	self assert: label2 bounds equals: (70@40 corner: 120@60).
	self assert: morph2 bounds equals: (120@60 corner: 180@80)

]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testColumnNotHomogeneousPairedRowsAndColumns [
	"Paired elements in rows and columns
	
	-----------
	| 50 | 60 |
	-----------
	| 50 | 60 |
	-----------
	
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@1.
	self place: label2 at: 1@2.
	self place: morph2 at: 2@2.
	
	layout := self newLayout.
	layout layout beColumnNotHomogeneous.
	"make columns differ, to make each column different"
	(self styleExtent: 30@20) applyTo: label1.
	(self styleExtent: 50@20) applyTo: morph1.
	(self styleExtent: 40@20) applyTo: label2.
	(self styleExtent: 60@20) applyTo: morph2.
	
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (0@0 corner: 40@20).
	self assert: morph1 bounds equals: (40@0 corner: 100@20).	
	self assert: label2 bounds equals: (0@20 corner: 40@40).
	self assert: morph2 bounds equals: (40@20 corner: 100@40)

]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testColumnSpacing [
	"
	---------------
	| 50 | 5 | 50 |
	---------------
	| 50 | 5 | 50 |
	---------------
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@1.
	self place: label2 at: 1@2.
	self place: morph2 at: 2@2.
	
	(layout := self newLayout) layout columnSpacing: 5.
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (0@0 corner: 50@20).
	self assert: morph1 bounds equals: (55@0 corner: 105@20).
	self assert: label2 bounds equals: (0@20 corner: 50@40).
	self assert: morph2 bounds equals: (55@20 corner: 105@40)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testAlignedColumnButtonLabelChangeDoesNotOverlapNextColumn [

	| presenter button input window grid |
	presenter := SpPresenter new.
	button := presenter newButton
		label: 'Go';
		yourself.
	input := presenter newTextInput.
	presenter layout: (SpGridLayout new
		beColumnNotHomogeneous;
		column: 1 withConstraints: [ :c | c hAlignEnd ];
		column: 2 withConstraints: [ :c | c beExpand ];
		add: button atPoint: 1 @ 1;
		add: input atPoint: 2 @ 1;
		yourself).

	window := presenter open.
	[
		window adapter widget extent: 400 @ 200.
		window adapter widget doLayoutIn: (0 @ 0 extent: 400 @ 200).
		button label: 'Cancel'.
		window adapter widget doLayoutIn: (0 @ 0 extent: 400 @ 200).
		grid := presenter adapter widget.
		self assert: grid submorphs first firstSubmorph right <= grid submorphs second left ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testAlignedColumnHiddenLabelDoesNotExpandEmptyColumn [

	| presenter label input window grid |
	presenter := SpPresenter new.
	label := presenter newLabel
		label: 'Hello';
		yourself.
	input := presenter newTextInput.
	presenter layout: (SpGridLayout new
		beColumnNotHomogeneous;
		column: 1 withConstraints: [ :c | c hAlignEnd ];
		column: 2 withConstraints: [ :c | c beExpand ];
		add: label atPoint: 1 @ 1;
		add: input atPoint: 2 @ 1;
		yourself).

	window := presenter open.
	[
		window adapter widget extent: 400 @ 200.
		window adapter widget doLayoutIn: (0 @ 0 extent: 400 @ 200).
		label hide.
		window adapter widget doLayoutIn: (0 @ 0 extent: 400 @ 200).
		grid := presenter adapter widget.
		self assert: grid submorphs first width < 100.
		self assert: grid submorphs second width > 200 ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testAlignedColumnInputDoesNotPushNextRowOutOfWindow [

	| presenter row1Label row2Label numberInput window grid |
	presenter := SpPresenter new.
	row1Label := presenter newLabel
		label: 'Row 1';
		yourself.
	row2Label := presenter newLabel
		label: 'Row 2';
		yourself.
	numberInput := presenter newNumberInput.
	presenter layout: (SpGridLayout new
		beColumnNotHomogeneous;
		column: 1 withConstraints: [ :c | c beExpand ];
		column: 2 withConstraints: [ :c | c hAlignEnd ];
		add: row1Label atPoint: 1 @ 1;
		add: numberInput atPoint: 2 @ 1;
		add: row2Label atPoint: 1 @ 2;
		yourself).

	window := presenter open.
	[
		window adapter widget extent: 400 @ 400.
		window adapter widget doLayoutIn: (0 @ 0 extent: 400 @ 400).
		grid := presenter adapter widget.
		self assert: (grid submorphs third top - grid submorphs first top) < 60 ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testAlignedColumnNestedPresenterLayoutReplacementUpdatesWidth [

	| presenter nested button1 button2 window grid widthBefore widthAfter |
	presenter := SpPresenter new.
	nested := SpPresenter new.
	button1 := nested newButton
		label: 'A';
		yourself.
	button2 := nested newButton
		label: 'B';
		yourself.
	nested layout: (SpBoxLayout newLeftToRight
		add: button1 width: 40;
		yourself).
	presenter layout: (SpGridLayout new
		beColumnNotHomogeneous;
		column: 1 withConstraints: [ :c | c hAlignEnd ];
		column: 2 withConstraints: [ :c | c beExpand ];
		add: nested atPoint: 1 @ 1;
		add: presenter newTextInput atPoint: 2 @ 1;
		yourself).

	window := presenter open.
	[
		window adapter widget extent: 400 @ 200.
		window adapter widget doLayoutIn: (0 @ 0 extent: 400 @ 200).
		grid := presenter adapter widget.
		widthBefore := grid submorphs first width.
		nested layout: (SpBoxLayout newLeftToRight
			add: button2 width: 160;
			yourself).
		window adapter widget doLayoutIn: (0 @ 0 extent: 400 @ 200).
		widthAfter := grid submorphs first width.
		self assert: widthAfter > widthBefore ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testColumnSpacingOfAnExpandedColumnStaysInsideTheGrid [

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 2 @ 1.
	self place: label2 at: 1 @ 2 span: 2 @ 1.
	panel removeMorph: morph2.

	(layout := self newLayout) layout
		columnSpacing: 10;
		column: 2 expand: true.
	layout layout: panel in: (0 @ 0 corner: 100 @ 100).

	self assert: label1 bounds equals: (0 @ 0 corner: 50 @ 20).
	self assert: morph1 bounds equals: (60 @ 0 corner: 100 @ 20).
	self assert: label2 bounds equals: (0 @ 20 corner: 100 @ 40)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testColumnSpacingOfHomogeneousColumnsStaysInsideTheGrid [

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 2 @ 1.
	self place: label2 at: 1 @ 2 span: 2 @ 1.
	panel removeMorph: morph2.

	(layout := self newLayout) layout
		beColumnHomogeneous;
		columnSpacing: 10.
	layout layout: panel in: (0 @ 0 corner: 100 @ 100).

	self assert: label1 bounds equals: (0 @ 0 corner: 45 @ 20).
	self assert: morph1 bounds equals: (55 @ 0 corner: 100 @ 20).
	self assert: label2 bounds equals: (0 @ 20 corner: 100 @ 40)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testExpandedRowKeepsItsMinHeight [
	"There is no remaining height for the second row: the first one takes all of it."

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 2 @ 1.
	self place: label2 at: 1 @ 2.
	self place: morph2 at: 2 @ 2.
	(self styleMinExtent: 10 @ 30) applyTo: morph2.

	(layout := self newLayout) layout row: 2 expand: true.
	layout layout: panel in: (0 @ 0 corner: 100 @ 20).

	self assert: label1 bounds equals: (0 @ 0 corner: 50 @ 20).
	self assert: label2 bounds equals: (0 @ 20 corner: 50 @ 50)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testExpandedRowKeepsTheHeightOfAWrappingLabel [

	| presenter label text window |
	presenter := SpPresenter new.
	presenter layout: (SpGridLayout new
		 rowSpacing: 5;
		 row: 1 expand: true;
		 row: 2 expand: true;
		 add: (label := presenter newLabel
			           label: (String loremIpsum: 400);
			           beWrap;
			           yourself)
		 atPoint: 1 @ 1;
		 add: (text := presenter newText) atPoint: 1 @ 2;
		 yourself).
	window := presenter open.
	[
		window resize: 300 @ 400.
		window adapter widget fullBounds.
		"The label knows its height once it has its width, so the grid needs another layout, as when the window is drawn"
		presenter adapter widget
			layoutChanged;
			fullBounds.
		self assert: text adapter widget top equals: label adapter widget bottom + 5.
		self assert: text adapter widget height > 0 ] ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testExpandedRowShrinksWithThePanel [

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 2 @ 1.
	self place: label2 at: 1 @ 2.
	self place: morph2 at: 2 @ 2.

	(layout := self newLayout) layout row: 2 expand: true.
	layout layout: panel in: (0 @ 0 corner: 100 @ 200).
	self assert: label2 bounds equals: (0 @ 20 corner: 50 @ 200).

	layout layout: panel in: (0 @ 0 corner: 100 @ 100).
	self assert: label2 bounds equals: (0 @ 20 corner: 50 @ 100)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testExpandedRowTakesTheRemainingHeight [
	"
	+---+----+----+
	| 5 | 5  | 5  |
	+---+----+----+
	| 5 | 20 | 20 |
	+---+----+----+
	| 5 | 60 | 60 |
	+---+----+----+
	The rows have a spacing of 10.
	"

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 2 @ 1.
	self place: label2 at: 1 @ 2.
	self place: morph2 at: 2 @ 2.

	(layout := self newLayout) layout
		borderWidth: 5;
		rowSpacing: 10;
		row: 2 expand: true.
	layout layout: panel in: (0 @ 0 corner: 100 @ 100).

	self assert: label1 bounds equals: (5 @ 5 corner: 55 @ 25).
	self assert: morph1 bounds equals: (55 @ 5 corner: 105 @ 25).
	self assert: label2 bounds equals: (5 @ 35 corner: 55 @ 95).
	self assert: morph2 bounds equals: (55 @ 35 corner: 105 @ 95)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testExpandedRowsShareTheHeightLeftByAMinHeight [
	"The min height of the second row is more than its share, so the first one takes less."

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 2 @ 1.
	self place: label2 at: 1 @ 2.
	self place: morph2 at: 2 @ 2.
	(self styleMinExtent: 10 @ 80) applyTo: morph2.

	(layout := self newLayout) layout
		row: 1 expand: true;
		row: 2 expand: true.
	layout layout: panel in: (0 @ 0 corner: 100 @ 100).

	self assert: label1 bounds equals: (0 @ 0 corner: 50 @ 20).
	self assert: label2 bounds equals: (0 @ 20 corner: 50 @ 100)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testExpandedRowsShareTheRemainingHeight [

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 1 @ 2.
	self place: label2 at: 1 @ 3.
	self place: morph2 at: 1 @ 4.

	(layout := self newLayout) layout
		row: 1 expand: true;
		row: 3 expand: true.
	layout layout: panel in: (0 @ 0 corner: 100 @ 100).

	self assert: label1 bounds equals: (0 @ 0 corner: 50 @ 30).
	self assert: morph1 bounds equals: (0 @ 30 corner: 50 @ 50).
	self assert: label2 bounds equals: (0 @ 50 corner: 50 @ 80).
	self assert: morph2 bounds equals: (0 @ 80 corner: 50 @ 100)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testLayoutIn [
	"This is a meta-test that tries all the others (just to have access to all tests while seeing 
	 the class. Yes, I know that means all tests are executed twice in CI, but they are fast :)"

	(self class localSelectors 
		reject: [ :each | each = #testLayoutIn ])
		select: [ :each | each beginsWith: 'test' ]
		thenDo: [ :each |
			self setUp.
			self perform: each.
			self tearDown ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testMinExtentOfIncludesSpacingAndBorder [
	"Two columns of 50, two rows of 20, a column spacing of 3, a row spacing of 2 and a border of 5: 5 + 50 + 3 + 50 + 5 = 113 wide and 5 + 20 + 2 + 20 + 5 = 52 high."

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 2 @ 1.
	self place: label2 at: 1 @ 2.
	self place: morph2 at: 2 @ 2.

	(layout := self newLayout) layout
		borderWidth: 5;
		columnSpacing: 3;
		rowSpacing: 2.
	panel
		hResizing: #shrinkWrap;
		vResizing: #shrinkWrap.

	self assert: (layout minExtentOf: panel in: (0 @ 0 corner: 100 @ 100)) equals: 113 @ 52
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testMinExtentOfIsZeroInDirectionsNotShrinkWrapped [

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 2 @ 1.
	self place: label2 at: 1 @ 2.
	self place: morph2 at: 2 @ 2.

	layout := self newLayout.
	panel
		hResizing: #spaceFill;
		vResizing: #shrinkWrap.

	self assert: (layout minExtentOf: panel in: (0 @ 0 corner: 100 @ 100)) equals: 0 @ 40
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testNonHomogeneousColumnWithHAlignEndDoesNotOverlapToggleButton [

	| presenter toggle textInput window |
	presenter := SpPresenter new.
	toggle := presenter newToggleButton
		label: 'Auto';
		yourself.
	textInput := presenter newTextInput.
	presenter layout: (SpGridLayout new
		beColumnNotHomogeneous;
		column: 1 withConstraints: [ :c | c hAlignEnd ];
		column: 2 withConstraints: [ :c | c beExpand ];
		add: toggle atPoint: 1 @ 1;
		add: textInput atPoint: 2 @ 1;
		yourself).
	window := presenter open.
	[
		window resize: 500 @ 200.
		window adapter widget fullBounds.
		self assert: toggle adapter widget right <= textInput adapter widget left ] ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testNonHomogeneousColumnWithHAlignEndPreservesChildWidthAndAlignsRight [

	| presenter longLabel shortLabel textInput1 textInput2 window |
	presenter := SpPresenter new.
	longLabel := presenter newLabel
		             label: 'Test 1  with long name';
		             yourself.
	shortLabel := presenter newLabel
		              label: 'Test 2';
		              yourself.
	textInput1 := presenter newTextInput.
	textInput2 := presenter newTextInput.
	presenter layout: (SpGridLayout new
		 beColumnNotHomogeneous;
		 column: 1 withConstraints: [ :c | c hAlignEnd ];
		 column: 2 withConstraints: [ :c | c beExpand ];
		 add: longLabel atPoint: 1 @ 1;
		 add: textInput1 atPoint: 2 @ 1;
		 add: shortLabel atPoint: 1 @ 2;
		 add: textInput2 atPoint: 2 @ 2;
		 yourself).
	window := presenter open.
	[
		window resize: 500 @ 200.
		window adapter widget fullBounds.
		self assert: longLabel adapter widget right <= textInput1 adapter widget left.
		self assert: shortLabel adapter widget right equals: longLabel adapter widget right.
		self assert: shortLabel adapter widget left > longLabel adapter widget left ] ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testNonHomogeneousColumnWithHAlignEndUpdatesWhenLabelTextChanges [

	| presenter label textInput window |
	presenter := SpPresenter new.
	label := presenter newLabel
		label: '0';
		yourself.
	textInput := presenter newTextInput.
	presenter layout: (SpGridLayout new
		beColumnNotHomogeneous;
		column: 1 withConstraints: [ :c | c hAlignEnd ];
		column: 2 withConstraints: [ :c | c beExpand ];
		add: label atPoint: 1 @ 1;
		add: textInput atPoint: 2 @ 1;
		yourself).
	window := presenter open.
	[
		window resize: 500 @ 200.
		window adapter widget fullBounds.
		label label: '100% longer label text'.
		window adapter widget fullBounds.
		self assert: label adapter widget right <= textInput adapter widget left ] ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testNonHomogeneousRowWithVAlignCenterDoesNotOverlapDropList [

	| presenter dropList label window |
	presenter := SpPresenter new.
	dropList := presenter newDropList
		items: #( 'One' 'Two' );
		yourself.
	label := presenter newLabel
		label: 'Below';
		yourself.
	presenter layout: (SpGridLayout new
		beRowNotHomogeneous;
		row: 1 withConstraints: [ :c | c vAlignCenter ];
		add: dropList atPoint: 1 @ 1;
		add: label atPoint: 1 @ 2;
		yourself).
	window := presenter open.
	[
		window resize: 500 @ 200.
		window adapter widget fullBounds.
		self assert: dropList adapter widget bottom <= label adapter widget top ] ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testRowSpacing [
	"
	-----------
	| 50 | 50 |
	-----------
	| 5  | 5  |
	-----------
	| 50 | 50 |
	-----------
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@1.
	self place: label2 at: 1@2.
	self place: morph2 at: 2@2.
	
	(layout := self newLayout) layout rowSpacing: 5.
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (0@0 corner: 50@20).
	self assert: morph1 bounds equals: (50@0 corner: 100@20).
	self assert: label2 bounds equals: (0@25 corner: 50@45).
	self assert: morph2 bounds equals: (50@25 corner: 100@45)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testRowSpacingOfHomogeneousRowsStaysInsideTheGrid [

	| layout |
	self place: label1 at: 1 @ 1.
	self place: morph1 at: 1 @ 2.
	self place: label2 at: 2 @ 1 span: 1 @ 2.
	panel removeMorph: morph2.

	(layout := self newLayout) layout
		beRowHomogeneous;
		rowSpacing: 10.
	layout layout: panel in: (0 @ 0 corner: 100 @ 100).

	self assert: label1 bounds equals: (0 @ 0 corner: 50 @ 45).
	self assert: morph1 bounds equals: (0 @ 55 corner: 50 @ 100).
	self assert: label2 bounds equals: (50 @ 0 corner: 100 @ 100)
]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testSpanColumn [
	"Each element in a different row and column
	
	--------------------
	| 50  |  50  | 50  | 
	--------------------
	|     |        100 | 
	--------------------
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@1.
	self place: label2 at: 3@1.
	self place: morph2 at: 2@2 span: 2@1.
	
	layout := self newLayout.
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (0@0 corner: 50@20).
	self assert: morph1 bounds equals: (50@0 corner: 100@20).	
	self assert: label2 bounds equals: (100@0 corner: 150@20).
	self assert: morph2 bounds equals: (50@20 corner: 150@40)

]

{ #category : 'tests' }
SpMorphicGridLayoutTest >> testSpanRow [
	"Each element in a different row and column
	
	--------------------
	| 50  |      |     | 
	-------  50  -------
	| 50  |      | 50  | 
	--------------------
	"
	| layout |
	
	self place: label1 at: 1@1.
	self place: morph1 at: 2@1 span: 1@2.
	self place: label2 at: 1@2.
	self place: morph2 at: 3@2.
	
	layout := self newLayout.
	layout layout: panel in: (0@0 corner: 100@100).
	
	self assert: label1 bounds equals: (0@0 corner: 50@20).
	self assert: morph1 bounds equals: (50@0 corner: 100@40).	
	self assert: label2 bounds equals: (0@20 corner: 50@40).
	self assert: morph2 bounds equals: (100@20 corner: 150@40)
]
