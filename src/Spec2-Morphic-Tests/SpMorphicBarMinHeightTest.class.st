Class {
	#name : 'SpMorphicBarMinHeightTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'private' }
SpMorphicBarMinHeightTest >> assertPresenter: aPresenter hasMinHeightAtLeast: expectedHeight [

	| container window widget |
	container := SpPresenter new
		layout: (SpBoxLayout newTopToBottom
			add: (SpBoxLayout newLeftToRight
				add: aPresenter;
				yourself)
			expand: false;
			add: SpNullPresenter new;
			yourself);
		yourself.

	window := container open.
	[
		widget := aPresenter adapter widget.
		self assert: widget minExtent y >= expectedHeight.
		self assert: widget height >= expectedHeight ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicBarMinHeightTest >> testActionBarPreservesDefaultHeightInNestedRow [

	self
		assertPresenter: SpActionBarPresenter new
		hasMinHeightAtLeast: SpMorphicActionBarAdapter defaultHeight
]

{ #category : 'tests' }
SpMorphicBarMinHeightTest >> testButtonBarPreservesDefaultHeightInNestedRow [

	self
		assertPresenter: SpButtonBarPresenter new
		hasMinHeightAtLeast: SpMorphicButtonBarAdapter defaultHeight
]

{ #category : 'tests' }
SpMorphicBarMinHeightTest >> testMenuBarPreservesDefaultHeightInNestedRow [

	self
		assertPresenter: SpMenuBarPresenter new
		hasMinHeightAtLeast: 24 * self currentWorld displayScaleFactor
]

{ #category : 'tests' }
SpMorphicBarMinHeightTest >> testSliderPreservesDefaultHeightInNestedRow [

	self
		assertPresenter: SpSliderPresenter new
		hasMinHeightAtLeast: 25
]

{ #category : 'tests' }
SpMorphicBarMinHeightTest >> testStatusBarPreservesDefaultHeightInNestedRow [

	self
		assertPresenter: SpStatusBarPresenter new
		hasMinHeightAtLeast: SpMorphicStatusBarAdapter defaultHeight
]

{ #category : 'tests' }
SpMorphicBarMinHeightTest >> testToolbarPreservesDisplayModeHeightInNestedRow [

	| toolbar |
	toolbar := SpToolbarPresenter new.
	toolbar add: (SpToolbarButtonPresenter new label: 'Run'; yourself).
	self
		assertPresenter: toolbar
		hasMinHeightAtLeast: toolbar displayMode height
]
