Class {
	#name : 'SpMorphicBoxChildLayoutTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'helpers' }
SpMorphicBoxChildLayoutTest >> morphLaidOutAtOnceBy: aLayout [
	"Answer a panel that is laid out as soon as it gets its bounds, in the middle of the layout of its owner."

	| morphClass |
	morphClass := Morph newAnonymousSubclass.
	morphClass compile: 'layoutInBounds: aRectangle super layoutInBounds: aRectangle. self fullBounds'.
	^ morphClass new
		  layoutPolicy: aLayout;
		  hResizing: #spaceFill;
		  vResizing: #spaceFill;
		  yourself
]

{ #category : 'tests' }
SpMorphicBoxChildLayoutTest >> testAnotherLayoutInTheMiddleOfAHorizontalOne [

	| layout outer inner last |
	layout := SpMorphicBoxChildLayout new specLayout: SpBoxLayout newHorizontal.
	inner := (self morphLaidOutAtOnceBy: layout)
		         listDirection: #leftToRight;
		         addMorphBack: (Morph new extent: 30 @ 20);
		         yourself.
	outer := Morph new
		         listDirection: #leftToRight;
		         addMorphBack: inner;
		         addMorphBack: (last := Morph new extent: 40 @ 20);
		         yourself.
	layout layout: outer in: (0 @ 0 extent: 300 @ 20).
	self assert: inner width equals: 260.
	self assert: last left equals: inner right
]

{ #category : 'tests' }
SpMorphicBoxChildLayoutTest >> testAnotherLayoutInTheMiddleOfAVerticalOne [

	| layout outer inner last |
	layout := SpMorphicBoxChildLayout new specLayout: SpBoxLayout newVertical.
	inner := (self morphLaidOutAtOnceBy: layout)
		         listDirection: #topToBottom;
		         addMorphBack: (Morph new extent: 20 @ 30);
		         yourself.
	outer := Morph new
		         listDirection: #topToBottom;
		         addMorphBack: inner;
		         addMorphBack: (last := Morph new extent: 20 @ 40);
		         yourself.
	layout layout: outer in: (0 @ 0 extent: 20 @ 300).
	self assert: inner height equals: 260.
	self assert: last top equals: inner bottom
]

{ #category : 'tests' }
SpMorphicBoxChildLayoutTest >> testHorizontalLayoutIgnoresVisibleChildWithDisableTableLayout [

	| layout container skippedZero skippedSized normal |
	layout := SpMorphicBoxChildLayout new specLayout: SpBoxLayout newHorizontal.
	skippedZero := Morph new
		               bounds: (10 @ 15 extent: 0 @ 50);
		               disableTableLayout: true;
		               yourself.
	skippedSized := Morph new
		                bounds: (20 @ 25 extent: 30 @ 50);
		                disableTableLayout: true;
		                yourself.
	normal := Morph new
		          hResizing: #spaceFill;
		          vResizing: #spaceFill;
		          yourself.
	container := Morph new
		             listDirection: #leftToRight;
		             addMorphBack: skippedZero;
		             addMorphBack: skippedSized;
		             addMorphBack: normal;
		             yourself.
	layout layout: container in: (0 @ 0 extent: 200 @ 100).
	self assert: skippedZero bounds equals: (10 @ 15 extent: 0 @ 50).
	self assert: skippedSized bounds equals: (20 @ 25 extent: 30 @ 50).
	self assert: normal bounds equals: (0 @ 0 extent: 200 @ 100)
]

{ #category : 'tests' }
SpMorphicBoxChildLayoutTest >> testVerticalLayoutIgnoresVisibleChildWithDisableTableLayout [

	| layout container skippedZero skippedSized normal |
	layout := SpMorphicBoxChildLayout new specLayout: SpBoxLayout newVertical.
	skippedZero := Morph new
		               bounds: (10 @ 15 extent: 50 @ 0);
		               disableTableLayout: true;
		               yourself.
	skippedSized := Morph new
		                bounds: (20 @ 25 extent: 50 @ 30);
		                disableTableLayout: true;
		                yourself.
	normal := Morph new
		          hResizing: #spaceFill;
		          vResizing: #spaceFill;
		          yourself.
	container := Morph new
		             listDirection: #topToBottom;
		             addMorphBack: skippedZero;
		             addMorphBack: skippedSized;
		             addMorphBack: normal;
		             yourself.
	layout layout: container in: (0 @ 0 extent: 100 @ 200).
	self assert: skippedZero bounds equals: (10 @ 15 extent: 50 @ 0).
	self assert: skippedSized bounds equals: (20 @ 25 extent: 50 @ 30).
	self assert: normal bounds equals: (0 @ 0 extent: 100 @ 200)
]
