Class {
	#name : 'SpTextPresenterDecoratorMorphicAdapterTest',
	#superclass : 'TestCase',
	#instVars : [
		'decorator',
		'adapter',
		'widget'
	],
	#category : 'Spec2-Code-Backend-Tests',
	#package : 'Spec2-Code-Backend-Tests'
}

{ #category : 'helpers' }
SpTextPresenterDecoratorMorphicAdapterTest >> openWithClickableDecorationDuring: aBlock [
	"Give aBlock the segment of an underline on the first word of an opened code presenter, and a collection receiving its clicks"

	| presenter window clicks |
	clicks := OrderedCollection new.
	presenter := SpCodePresenter new.
	presenter
		beForScripting;
		text: 'foo := 3 + 4. bar := foo factorial'.
	window := presenter open.
	[
		adapter := presenter adapter.
		widget := adapter widget.
		decorator
			highlightColor: nil;
			interval: (1 to: 4);
			whenCommandClickedDo: [ clicks add: #click ].
		presenter addTextSegmentDecoration: decorator.
		widget textArea fullBounds.
		aBlock value: widget segments first value: clicks ] ensure: [ window close ]
]

{ #category : 'helpers' }
SpTextPresenterDecoratorMorphicAdapterTest >> press: buttonsAndModifiers on: aMorph [
	"Send a mouse down in the middle of aMorph the way the hand does, through the text area"

	| textArea |
	textArea := widget textArea.
	textArea processEvent: (MouseButtonEvent new
			 setType: #mouseDown
			 position: aMorph bounds center
			 which: MouseButtonEvent redButton
			 buttons: buttonsAndModifiers
			 hand: self currentHand
			 stamp: Time millisecondClockValue).
	self currentHand releaseMouseFocus
]

{ #category : 'running' }
SpTextPresenterDecoratorMorphicAdapterTest >> setUp [
	super setUp.
	decorator := SpTextPresenterDecorator new.
	decorator highlightColor: Color red.	
	decorator underlineColor: Color green.
	decorator title: 'Test segment decoration'.
	decorator icon: (self iconNamed: #halt).
	decorator iconBlock: [ :seg| seg].
	decorator interval: (1 to: 42).
	adapter := SpMorphicTextAdapter adapt: SpTextPresenter new.
	widget := adapter widget
]

{ #category : 'tests' }
SpTextPresenterDecoratorMorphicAdapterTest >> testAddTextPresenterDecorator [
	self assertEmpty: widget segments.
	adapter addTextSegmentDecoration: decorator.
	self assert: widget segments size equals: 1.
	self assert: widget segments first class identicalTo: RubUnderlinedSegmentMorph 
]

{ #category : 'tests - click' }
SpTextPresenterDecoratorMorphicAdapterTest >> testCommandClickOnADecorationRunsItsBlockOnce [

	self openWithClickableDecorationDuring: [ :segment :clicks |
			self press: MouseButtonEvent redButton + 64 on: segment.
			self assert: clicks asArray equals: #( click ) ]
]

{ #category : 'tests - click' }
SpTextPresenterDecoratorMorphicAdapterTest >> testCommandClickStillWorksAfterStyling [

	self openWithClickableDecorationDuring: [ :segment :clicks |
			adapter refreshStyling.
			self press: MouseButtonEvent redButton + 64 on: segment.
			self assert: clicks asArray equals: #( click ) ]
]

{ #category : 'tests - click' }
SpTextPresenterDecoratorMorphicAdapterTest >> testPlainClickOnADecorationIsLeftToTheText [

	self openWithClickableDecorationDuring: [ :segment :clicks |
			self press: MouseButtonEvent redButton on: segment.
			self assertEmpty: clicks ]
]

{ #category : 'tests' }
SpTextPresenterDecoratorMorphicAdapterTest >> testRemoveAllTextPresenterDecorators [
	self assertEmpty: widget segments.
	adapter addTextSegmentDecoration: decorator.
	adapter removeAllTextSegmentDecorations.
	self assertEmpty: widget segments
]

{ #category : 'tests' }
SpTextPresenterDecoratorMorphicAdapterTest >> testRemoveAllTextPresenterDecoratorsWhenThereAreMoreThanOne [

	| anotherDecorator |
	anotherDecorator := SpTextPresenterDecorator new.
	anotherDecorator highlightColor: Color red.	
	anotherDecorator title: 'Another test segment decoration'.
	anotherDecorator icon: (self iconNamed: #halt).
	anotherDecorator iconBlock: [ :seg| seg].
	anotherDecorator interval: (42 to: 90).

	self assertEmpty: widget segments.
	adapter addTextSegmentDecoration: decorator.
	adapter addTextSegmentDecoration: anotherDecorator.
	adapter removeAllTextSegmentDecorations.
	self assertEmpty: widget segments
]

{ #category : 'tests - click' }
SpTextPresenterDecoratorMorphicAdapterTest >> testRemovedDecorationIsNoLongerClickable [

	self openWithClickableDecorationDuring: [ :segment :clicks |
			adapter removeAllTextSegmentDecorations.
			self deny: (widget textArea submorphs includes: segment) ]
]

{ #category : 'tests' }
SpTextPresenterDecoratorMorphicAdapterTest >> testTransformTextPresenterDecoratorToSegment [
]
