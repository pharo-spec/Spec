Class {
	#name : 'SpTextPresenterDecoratorTest',
	#superclass : 'TestCase',
	#instVars : [
		'decorator'
	],
	#category : 'Spec2-Tests-Core-Widgets',
	#package : 'Spec2-Tests',
	#tag : 'Core-Widgets'
}

{ #category : 'running' }
SpTextPresenterDecoratorTest >> setUp [
	super setUp.
	decorator := SpTextPresenterDecorator new

]

{ #category : 'tests' }
SpTextPresenterDecoratorTest >> testDiffPresenterIgnoresTextSegmentDecorations [

	| diffPresenter |
	diffPresenter := SpDiffPresenter new.
	self
		shouldnt: [ diffPresenter addTextSegmentDecoration: decorator ]
		raise: MessageNotUnderstood.
	self
		shouldnt: [ diffPresenter removeAllTextSegmentDecorations ]
		raise: MessageNotUnderstood
]

{ #category : 'tests' }
SpTextPresenterDecoratorTest >> testForHighlight [

	decorator := SpTextPresenterDecorator forHighlight.
	
	self 
		assert: decorator highlightColor 
		equals: SpTextPresenterDecorator defaultHighlightColor.
	self 
		assert: decorator underlineColor
		equals: SpTextPresenterDecorator defaultUnderlineColor
]

{ #category : 'tests' }
SpTextPresenterDecoratorTest >> testIsClickableOnlyWithACommandClickBlock [

	self deny: decorator isClickable.
	decorator whenCommandClickedDo: [ ].
	self assert: decorator isClickable
]

{ #category : 'tests' }
SpTextPresenterDecoratorTest >> testStartStop [
	decorator interval: (0 to: 10).
	self assert: decorator start equals: 0.
	self assert: decorator stop equals: 10.
]
