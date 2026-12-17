Class {
	#name : 'SpPanedLayoutAdapterTest',
	#superclass : 'SpLayoutAdapterTest',
	#category : 'Spec2-Backend-Tests-Layout',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Layout'
}

{ #category : 'testing' }
SpPanedLayoutAdapterTest class >> isAbstract [

	^ self == SpPanedLayoutAdapterTest
]

{ #category : 'helpers' }
SpPanedLayoutAdapterTest >> assert: aPresenter isShownBefore: anotherPresenter [

	| bounds otherBounds |
	backendForTest layOutWindowOf: self.
	bounds := backendForTest boundsOf: aPresenter adapter.
	otherBounds := backendForTest boundsOf: anotherPresenter adapter.
	self assert: bounds origin < otherBounds corner.
	self assert: (bounds right <= otherBounds left or: [ bounds bottom <= otherBounds top ])
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testAdapterElementsAreInExplicitOrder [
	| first second |
	
	layout first: (first := SpButtonPresenter new).
	layout second: (second := SpButtonPresenter new).
	self assert: self adapter children first equals: first adapter widget.
	self assert: self adapter children second equals: second adapter widget.
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testAddFirstElementAfterOpenAddsToAdapter [

	layout second: SpButtonPresenter new.
	self openInstance.
	
	layout first: SpButtonPresenter new.
	self assert: self adapter children size equals: 2
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testAddFirstTwiceReplacesChild [
	| first second |

	layout first: (first := SpButtonPresenter new).
	layout first: (second := SpButtonPresenter new).
	self assert: self adapter children first equals: second adapter widget
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testAddFirstTwiceSetsChildrenSingleTime [
	| first second |
	
	layout first: (first := SpButtonPresenter new).
	layout first: (second := SpButtonPresenter new).
	self assert: self adapter children size equals: 1
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testAddSecondElementAfterOpenAddsToAdapter [

	layout first: SpButtonPresenter new.
	self openInstance.
	
	layout second: SpButtonPresenter new.
	self assert: self adapter children size equals: 2
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testAddSecondTwiceReplacesChild [

	| first second |
	layout second: (first := SpButtonPresenter new).
	layout second: (second := SpButtonPresenter new).
	self
		assert: self adapter children first
		equals: second adapter widget
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testAddSecondTwiceSetsChildrenSingleTime [

	| first second |
	layout second: (first := SpButtonPresenter new).
	layout second: (second := SpButtonPresenter new).
	self assert: self adapter children size equals: 1
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testLayoutWithFirstElementIsNotEmpty [

	layout first: SpButtonPresenter new.
	self deny: self adapter isEmpty
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testLayoutWithSecondElementIsNotEmpty [

	layout second: SpButtonPresenter new.
	self deny: self adapter isEmpty
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testPositionOfSliderSharesTheSpace [

	| first second firstBounds secondBounds |
	layout
		positionOfSlider: 25 percent;
		first: (first := SpTextPresenter new);
		second: (second := SpTextPresenter new).
	self openInstance.
	backendForTest layOutWindowOf: self.

	firstBounds := backendForTest boundsOf: first adapter.
	secondBounds := backendForTest boundsOf: second adapter.
	self assert: (firstBounds area / (firstBounds area + secondBounds area) closeTo: 0.25 precision: 0.02)
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testRemoveFirstElementAddedAfterOpenRemovesFromAdapter [

	| element |
	layout first: (element := SpButtonPresenter new).
	self openInstance.

	layout remove: element.
	self assert: self adapter isEmpty
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testRemoveFirstElementRemovesFromAdapter [

	| element |
	layout first: (element := SpButtonPresenter new).
	layout remove: element.
	self assert: self adapter isEmpty
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testRemoveSecondElementAddedAfterOpenRemovesFromAdapter [

	| element |
	layout second: (element := SpButtonPresenter new).
	self openInstance.

	layout remove: element.
	self assert: self adapter isEmpty
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testRemoveSecondElementRemovesFromAdapter [

	| element |
	layout second: (element := SpButtonPresenter new).
	layout remove: element.
	self assert: self adapter isEmpty
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testReplaceFirstElementAfterOpenKeepsItsPlace [

	| first second |
	layout first: SpButtonPresenter new.
	layout second: (second := SpButtonPresenter new).
	self openInstance.

	layout first: (first := SpButtonPresenter new).

	self assert: first isShownBefore: second
]

{ #category : 'tests' }
SpPanedLayoutAdapterTest >> testReplaceSecondElementAfterOpenKeepsItsPlace [

	| first second |
	layout first: (first := SpButtonPresenter new).
	layout second: SpButtonPresenter new.
	self openInstance.

	layout second: (second := SpButtonPresenter new).

	self assert: first isShownBefore: second
]
