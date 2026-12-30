Class {
	#name : 'SpProgressBarStateTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests',
	#package : 'Spec2-Tests'
}

{ #category : 'tests' }
SpProgressBarStateTest >> testFixedProgressBarStateNotifiesWhenValueChanged [

	| state seen |
	seen := nil.
	state := SpFixedProgressBarState value: 0.1.
	state whenValueChangedDo: [ :newValue | seen := newValue ].
	state value: 0.5.

	self assert: seen equals: 0.5
]

{ #category : 'tests' }
SpProgressBarStateTest >> testProgressingProgressBarStateNotifiesWhenValueChanged [

	| state seen |
	seen := nil.
	state := SpProgressingProgressBarState progression: [ 0.5 ] every: 0.2 seconds.
	state whenValueChangedDo: [ :newValue | seen := newValue ].
	state currentValue: 0.7.

	self assert: seen equals: 0.7
]
