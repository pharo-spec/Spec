Class {
	#name : 'SpMorphicBoxLayoutTest',
	#superclass : 'TestCase',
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

{ #category : 'private' }
SpMorphicBoxLayoutTest >> performTest [
	"The tests must not change the extent remembered by the presenters for the rest of the system."

	SpPresenter disableExtentRememberingDuring: [ super performTest ]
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
SpMorphicBoxLayoutTest >> testWrappingLabelInNestedRowKeepsTheElementBelowNextToIt [
	"As message dialogs lay out their icon and message: the wrapping label is in a left-to-right row, and that row does not expand."

	| presenter row label below |
	presenter := SpPresenter new.
	label := presenter newLabel
		         label: 'A long label that cannot fit on one line in a narrow window';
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

	instance resize: 150 @ 300.
	self layOutWindow: instance.
	self assert: label adapter numberOfLines > 1.
	self assert: below adapter widget top equals: row adapter widget bottom.
	self assert: row adapter widget bottom >= label adapter widget bottom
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

{ #category : 'tests' }
SpMorphicBoxLayoutTest >> testWrappingLabelKeepsTheElementBelowNextToItWhenResized [

	| presenter label below |
	presenter := SpPresenter new.
	label := presenter newLabel
		         label: 'A long label that cannot fit on one line in a narrow window';
		         beWrap;
		         yourself.
	below := presenter newButton
		         label: 'Below';
		         yourself.
	presenter layout: (SpBoxLayout newTopToBottom
		 add: label expand: false;
		 add: below expand: false;
		 yourself).
	instance := presenter open.
	backend waitUntilUIRedrawed.

	"Narrower: the label takes more lines, the button must not overlap it"
	instance resize: 150 @ 300.
	self layOutWindow: instance.
	self assert: label adapter numberOfLines > 1.
	self assert: below adapter widget top equals: label adapter widget bottom.

	"Wider: the label takes one line, the button must not stay where the lines ended"
	instance resize: 700 @ 300.
	self layOutWindow: instance.
	self assert: label adapter numberOfLines equals: 1.
	self assert: below adapter widget top equals: label adapter widget bottom
]
