Class {
	#name : 'SpSpinnerMorphTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'tests' }
SpSpinnerMorphTest >> testMinExtentRespectsSpinnerExtent [

	| morph |
	morph := SpSpinnerMorph new.
	self assert: morph minExtent x >= morph extent x.
	self assert: morph minExtent y >= morph extent y
]

{ #category : 'tests' }
SpSpinnerMorphTest >> testSpinnerDoesNotCollapseInNestedHorizontalRow [

	| spinner container window widget |
	spinner := SpSpinnerPresenter new.
	container := SpPresenter new
		layout: (SpBoxLayout newTopToBottom
			add: (SpBoxLayout newLeftToRight
				add: spinner;
				yourself)
			expand: false;
			add: SpNullPresenter new;
			yourself);
		yourself.

	window := container open.
	[
		widget := spinner adapter widget.
		self assert: widget minExtent y >= SpSpinnerMorph spinnerForm height.
		self assert: widget height >= SpSpinnerMorph spinnerForm height ]
		ensure: [ window close ]
]
