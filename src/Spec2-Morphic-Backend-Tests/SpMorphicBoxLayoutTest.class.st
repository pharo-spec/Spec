Class {
	#name : 'SpMorphicBoxLayoutTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'instance',
		'backend'
	],
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'initialization' }
SpMorphicBoxLayoutTest >> initialize [

	super initialize.
	backend := SpMorphicBackendForTest new
]

{ #category : 'helpers' }
SpMorphicBoxLayoutTest >> layOutWindow: aWindowPresenter [
	"We need to lay out twice. As this is a wrapping morph, when the width changes, the height may change too (because of the wrapping, narrowing it can make it larger). We need to lay out twice to apply the changes to the height, too."

	aWindowPresenter adapter widget fullBounds.
	"a wrapping label whose height changed asks its owner to lay out again, in the next UI cycle"
	backend waitUntilUIRedrawed.
	aWindowPresenter adapter widget fullBounds
]

{ #category : 'running' }
SpMorphicBoxLayoutTest >> tearDown [
	instance
		ifNotNil: [ instance close.
			instance := nil ].
	super tearDown
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testAddWithPaddingHorizontal [
	| base presenter layout |

	base := SpBoxLayoutWithTableForTestPresenter new.
	presenter := SpLabelPresenter new.
	
	layout := SpBoxLayout newLeftToRight
		add: presenter expand: false fill: false padding: 10;
		yourself.
		
	base buildAdapterWithLayout: layout.

	"validate the widget is within a parent that keeps the widget with a padding"	
	self 
		assert: presenter adapter widget extent
		equals: (presenter adapter widget owner extent - (20@0))
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testAddWithPaddingVertical [
	| base presenter layout |

	base := SpBoxLayoutWithTableForTestPresenter new.
	presenter := SpLabelPresenter new.
	
	layout := SpBoxLayout newTopToBottom
		add: presenter expand: false fill: false padding: 10;
		yourself.
		
	base buildAdapterWithLayout: layout.

	"validate the widget is within a parent that keeps the widget with a padding"	
	self 
		assert: presenter adapter widget extent
		equals: (presenter adapter widget owner extent - (0@20))
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testBeHomogeneous [

	| presenter p1 p2 p3 presenterWidth width1 width2 width3 |
	presenter := SpPresenter new.
	presenter layout: (SpBoxLayout newHorizontal
			 beHomogeneous;
			 add: (p1 := presenter newButton);
			 add: (p2 := presenter newLabel);
			 add: (p3 := presenter newButton);
			 yourself).

	p1 label: 'Button'.
	p2 label: 'Label'.
	p3 label: 'Button'.

	[
	"190 = 5 window border + 180 + 5 window border. 180 is a multiple of 3 (all presenters have the same width)."
	presenter asWindow initialExtent: 190@150; open.
	backend waitUntilUIRedrawed ] ensure: [
		presenter withWindowDo: #close ].

	presenterWidth := presenter adapter widget width.
	width1 := p1 adapter widget width.
	width2 := p2 adapter widget width.
	width3 := p3 adapter widget width.
	self assert: presenterWidth equals: (width1 + width2 + width3).
	self assert: width1 equals: width2.
	self assert: width2 equals: width3
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testBeHomogeneousIgnoresVisibleChildWithDisableTableLayoutHorizontal [

	| layout panel box last |
	layout := SpBoxLayout newHorizontal
		          beHomogeneous;
		          yourself.
	panel := Morph new
		         layoutPolicy: (SpMorphicBoxChildLayout new specLayout: layout);
		         listDirection: #leftToRight;
		         hResizing: #spaceFill;
		         vResizing: #spaceFill;
		         addMorphBack: (Morph new disableTableLayout: true);
		         addMorphBack: Morph new;
		         addMorphBack: (last := Morph new);
		         yourself.
	box := Morph new
		       layoutPolicy: (SpMorphicBoxLayout new specLayout: layout);
		       listDirection: #leftToRight;
		       addMorphBack: panel;
		       addMorphBack: (Morph new extent: 0 @ 0);
		       bounds: (0 @ 0 extent: 300 @ 100);
		       yourself.
	box fullBounds.
	"two children share the box, and the last one is in the middle of the second half"
	self assert: last center x equals: 225
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testBeHomogeneousIgnoresVisibleChildWithDisableTableLayoutVertical [

	| layout panel box last |
	layout := SpBoxLayout newVertical
		          beHomogeneous;
		          yourself.
	panel := Morph new
		         layoutPolicy: (SpMorphicBoxChildLayout new specLayout: layout);
		         listDirection: #topToBottom;
		         hResizing: #spaceFill;
		         vResizing: #spaceFill;
		         addMorphBack: (Morph new disableTableLayout: true);
		         addMorphBack: Morph new;
		         addMorphBack: (last := Morph new);
		         yourself.
	box := Morph new
		       layoutPolicy: (SpMorphicBoxLayout new specLayout: layout);
		       listDirection: #topToBottom;
		       addMorphBack: panel;
		       addMorphBack: (Morph new extent: 0 @ 0);
		       bounds: (0 @ 0 extent: 100 @ 300);
		       yourself.
	box fullBounds.
	"two children share the box, and the last one is in the middle of the second half"
	self assert: last center y equals: 225
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testBeHomogeneousWorksWhenContractingWindow [

	| presenter p1 p2 p3 windowWidth presenterWidth width1 width2 width3 initialWindowWidth |
	presenter := SpPresenter new.
	presenter layout: (SpBoxLayout newHorizontal
			 beHomogeneous;
			 add: (p1 := presenter newButton);
			 add: (p2 := presenter newLabel);
			 add: (p3 := presenter newButton);
			 yourself).

	p1 label: 'Button'.
	p2 label: 'Label'.
	p3 label: 'Button'.

	[
	"190 = 5 window border + 180 + 5 window border. 180 is a multiple of 3 (all presenters have the same width)."
	presenter asWindow initialExtent: 190@150; open.
	backend waitUntilUIRedrawed.
	initialWindowWidth := presenter window adapter widget width.
	presenter withWindowDo: [ :window |
		window adapter widgetDo: [ :widget |
			"Keep the presenter's width a multiple of 3,
			 so that there are no rounding differences in the width of the nested presenters."
			widget extent: widget extent - (30 @ 50) ] ].
	backend waitUntilUIRedrawed ] ensure: [
		presenter withWindowDo: #close ].

	windowWidth := presenter window adapter widget width.
	presenterWidth := presenter adapter widget width.
	width1 := p1 adapter widget width.
	width2 := p2 adapter widget width.
	width3 := p3 adapter widget width.
	self assert: presenterWidth equals: (width1 + width2 + width3).
	self assert: width1 equals: width2.
	self assert: width2 equals: width3.
	self assert: windowWidth equals: presenterWidth + 10 "5 + 5 of the window borders"
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testBeHomogeneousWorksWhenExpandingWindow [

	| presenter p1 p2 p3 windowWidth presenterWidth width1 width2 width3 initialWindowWidth |
	presenter := SpPresenter new.
	presenter layout: (SpBoxLayout newHorizontal
			 beHomogeneous;
			 add: (p1 := presenter newButton);
			 add: (p2 := presenter newLabel);
			 add: (p3 := presenter newButton);
			 yourself).

	p1 label: 'Button'.
	p2 label: 'Label'.
	p3 label: 'Button'.

	[
	"190 = 5 window border + 180 + 5 window border. 180 is a multiple of 3 (all presenters have the same width)."
	presenter asWindow initialExtent: 190@150; open.
	backend waitUntilUIRedrawed.
	initialWindowWidth := presenter window adapter widget width.
	presenter withWindowDo: [ :window |
		window adapter widgetDo: [ :widget |
			"Keep the presenter's width a multiple of 3,
			 so that there are no rounding differences in the width of the nested presenters."
			widget extent: widget extent + (30 @ 10) ] ].
	backend waitUntilUIRedrawed ] ensure: [
		presenter withWindowDo: #close ].

	windowWidth := presenter window adapter widget width.
	presenterWidth := presenter adapter widget width.
	width1 := p1 adapter widget width.
	width2 := p2 adapter widget width.
	width3 := p3 adapter widget width.
	self assert: presenterWidth equals: (width1 + width2 + width3).
	self assert: width1 equals: width2.
	self assert: width2 equals: width3.
	self assert: windowWidth equals: presenterWidth + 10 "5 + 5 of the window borders"
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testClassIsDisplayedWithCorrectAlignment [

	| presenter table |
	presenter := SpBoxLayoutWithTableForTestPresenter new.
	instance := presenter open.

	table := presenter table adapter widget.
	self assert: instance window left <= table left.
	self assert: table left <= table submorphs first left
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testLayoutHeightTakesAllSpaceNeeded [

	| string presenter textPresenter layout |
	string := String loremIpsum withNoLineLongerThan: 80.

	presenter := SpPresenter new.

	textPresenter := SpTextPresenter new.
	textPresenter text: string.
	textPresenter propagateNaturalHeight: true.

	layout := SpBoxLayout newTopToBottom
		          add: textPresenter;
		          yourself.

	presenter
		layout: layout;
		build.

	self assert: presenter adapter widget height
		>= (string lines size * string asMorph height)
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testNestedLayoutModifiesHeightOfTopLayout [
	| base presenter layout |

	base := SpBoxLayoutWithTableForTestPresenter new.

	presenter := SpLabelPresenter new
		label: 'Test';
		yourself.
	
	layout := SpBoxLayout newTopToBottom
		add: (SpBoxLayout newLeftToRight 
				add: presenter expand: false;
				yourself) 
			expand: false;
		yourself.
		
	base buildAdapterWithLayout: layout.

	"validate the widget is within a parent that keeps the widget with a padding"	
	self 
		assert: presenter adapter widget owner owner height  
		equals: presenter adapter widget height
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testNonExpandedGridLayoutIsPlacedAfterItsPreviousSiblingInVerticalBox [

	| presenter label gridMorph boxMorph |
	presenter := SpPresenter new.
	presenter layout: (SpBoxLayout newTopToBottom
		 add: (label := presenter newLabel label: 'Label') expand: false;
		 add: (SpGridLayout new
			  beRowNotHomogeneous;
			  add: 'Grid label' atPoint: 1 @ 1;
			  add: presenter newTextInput atPoint: 2 @ 1;
			  row: 1 expand: false;
			  yourself)
		 expand: false;
		 yourself).

	[
		presenter open.
		backend waitUntilUIRedrawed.

		boxMorph := label adapter widget owner.
		gridMorph := boxMorph submorphs second.
		self assert: gridMorph top >= label adapter widget bottom.
		self assert: gridMorph width <= boxMorph width.
		gridMorph submorphs do: [ :child | self assert: (gridMorph bounds containsRect: child bounds) ] ] ensure: [ presenter withWindowDo: #close ]
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testNonExpandedGridLayoutWithAnExpandedRowTakesTheHeightOfItsCells [
	"The grid takes the height of its cells, so its row has no remaining height to take. It would keep the grid from shrinking otherwise."

	| presenter input below heightOfGrid gridMorph |
	presenter := SpPresenter new.
	presenter layout: (SpBoxLayout newTopToBottom
		 add: (SpGridLayout new
			  row: 1 expand: true;
			  add: (input := presenter newTextInput) atPoint: 1 @ 1;
			  yourself)
		 expand: false;
		 add: (below := presenter newLabel label: 'Below') expand: false;
		 yourself).

	[
		presenter asWindow
			initialExtent: 260 @ 220;
			open.
		backend waitUntilUIRedrawed.
		gridMorph := input adapter widget owner.
		heightOfGrid := gridMorph height.
		self assert: heightOfGrid < 100.

		gridMorph height: heightOfGrid + 100.
		gridMorph fullBounds.
		presenter adapter widget fullBounds.
		self assert: gridMorph height equals: heightOfGrid.
		self assert: below adapter widget top >= input adapter widget bottom ] ensure: [ presenter withWindowDo: #close ]
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testNonExpandedGridLayoutWithWrappingLabelIsPlacedBeforeItsNextSiblingInVerticalBox [

	| presenter label below |
	presenter := SpPresenter new.
	presenter layout: (SpBoxLayout newTopToBottom
		 add: (SpGridLayout new
			  beRowNotHomogeneous;
			  add: (label := presenter newLabel
				            label: 'A long label that wraps onto several lines in a narrow window';
				            wrap: true;
				            yourself)
			  atPoint: 1 @ 1;
			  add: presenter newTextInput atPoint: 2 @ 1;
			  row: 1 expand: false;
			  yourself)
		 expand: false;
		 add: (below := presenter newLabel label: 'Below') expand: false;
		 yourself).

	[
		presenter asWindow
			initialExtent: 260 @ 220;
			open.
		backend waitUntilUIRedrawed.

		self assert: label adapter widget height > 40.
		self assert: below adapter widget top >= label adapter widget bottom ] ensure: [ presenter withWindowDo: #close ]
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testPresenterTakesRightHeight [
	| presenter l1 l2 |
	
	(presenter := SpPresenter new) 
		layout: (SpBoxLayout newTopToBottom
			add: (l1 := presenter newLabel label: 'Line 1') expand: false;
			add: (l2 := presenter newLabel label: 'Line 2') expand: false;
			yourself).

	presenter build.

	self
		assert: presenter adapter widget height
		equals: l1 adapter widget height + l2 adapter widget height
]

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testWrappingLabelInNestedRowKeepsTheElementBelowNextToItWhenOpened [
	"As message dialogs lay out their icon and message, checked on the first layout, without resizing the window."

	| presenter row label below |
	presenter := SpPresenter new.
	label := presenter newLabel
		         label: (' ' join: (Array new: 150 withAll: 'word'));
		         beWrap;
		         yourself.
	below := presenter newButton
		         label: 'Below';
		         yourself.
	row := SpBoxLayout newLeftToRight
		       add: (presenter newImage image: (presenter iconNamed: 'box')) expand: false;
		       add: label expand: true;
		       yourself.
	presenter layout: (SpBoxLayout newTopToBottom
		 add: row expand: false;
		 add: below expand: false;
		 yourself).
	instance := presenter open.
	backend waitUntilUIRedrawed.
	self layOutWindow: instance.

	self assert: label adapter numberOfLines > 1.
	self assert: row adapter widget bottom equals: label adapter widget bottom.
	self assert: below adapter widget top equals: row adapter widget bottom
]
