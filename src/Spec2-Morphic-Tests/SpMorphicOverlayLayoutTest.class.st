Class {
	#name : 'SpMorphicOverlayLayoutTest',
	#superclass : 'SpBaseTest',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'accessing' }
SpMorphicOverlayLayoutTest class >> resources [

	^ { SpWorldResource }
]

{ #category : 'tests' }
SpMorphicOverlayLayoutTest >> testMinExtentOfInRespectsShrinkWrapDirections [

	| container mainMorph overlayMorph hiddenMorph |
	container := PanelMorph new
		hResizing: #spaceFill;
		vResizing: #shrinkWrap;
		layoutPolicy: SpMorphicOverlayLayout new;
		yourself.

	mainMorph := Morph new
		minWidth: 120;
		minHeight: 30;
		setProperty: #constraints toValue: SpOverlayConstraints new;
		yourself.

	overlayMorph := Morph new
		minWidth: 20;
		minHeight: 40;
		setProperty: #constraints toValue: (SpOverlayConstraints new beOverlay; yourself);
		yourself.

	hiddenMorph := Morph new
		minWidth: 500;
		minHeight: 500;
		visible: false;
		setProperty: #constraints toValue: (SpOverlayConstraints new beOverlay; yourself);
		yourself.

	container
		addMorphBack: mainMorph;
		addMorphBack: overlayMorph;
		addMorphBack: hiddenMorph.

	self assert: (container layoutPolicy minExtentOf: container in: container layoutBounds) equals: 0 @ 40.

	container hResizing: #shrinkWrap.
	self assert: (container layoutPolicy minExtentOf: container in: container layoutBounds) equals: 120 @ 40.

	container
		hResizing: #spaceFill;
		vResizing: #spaceFill.
	self assert: (container layoutPolicy minExtentOf: container in: container layoutBounds) equals: 0 @ 0
]

{ #category : 'tests' }
SpMorphicOverlayLayoutTest >> testOverlayLayoutDoesNotCollapseInVerticalBox [

	| overlay container window overlayWidget button |
	button := SpButtonPresenter new label: 'Main'; yourself.
	overlay := SpOverlayLayout new
		child: button;
		yourself.
	container := SpPresenter new
		layout: (SpBoxLayout newTopToBottom
			add: overlay expand: false;
			add: SpNullPresenter new;
			yourself);
		yourself.

	window := container open.
	[
		overlayWidget := button adapter widget owner.
		self assert: overlayWidget height >= button adapter widget minExtent y ]
		ensure: [ window close ]
]
