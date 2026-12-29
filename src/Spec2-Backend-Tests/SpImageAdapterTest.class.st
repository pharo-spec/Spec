Class {
	#name : 'SpImageAdapterTest',
	#superclass : 'SpAbstractWidgetAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpImageAdapterTest >> classToTest [

	^ SpImagePresenter
]

{ #category : 'helpers' }
SpImageAdapterTest >> formOf: aColor [

	^ (Form extent: 1000 @ 500 depth: 32)
		  fillColor: aColor;
		  yourself
]

{ #category : 'building' }
SpImageAdapterTest >> imageForm [

	^ (PNGReadWriter on: 
			(ZnBase64Encoder new decode: PolymorphSystemSettings pharoLogoContents) readStream) 
			nextImage
]

{ #category : 'helpers' }
SpImageAdapterTest >> openInSmallWindow [
	"The image does not fit in this window at its own size."

	self openInstance.
	self window resize: 300 @ 300.
	backendForTest layOutWindowOf: self
]

{ #category : 'helpers' }
SpImageAdapterTest >> shownColor [
	"Answer the color at the center of the image. An adapter can answer the form of the presenter, or a scaled copy of it."

	| form |
	form := self adapter image.
	^ form colorAt: form extent // 2
]

{ #category : 'tests' }
SpImageAdapterTest >> testAutoScaledImageFitsItsWidget [

	| shownExtent |
	presenter
		image: (self formOf: Color red);
		autoScale: true.
	self openInSmallWindow.

	shownExtent := backendForTest extentShownByImage: self adapter.
	self assert: shownExtent x equals: (backendForTest boundsOf: self adapter) width.
	self assert: (shownExtent x / shownExtent y closeTo: 2 precision: 0.05)
]

{ #category : 'tests' }
SpImageAdapterTest >> testAutoScaledImageThatDoesNotExpandIsVisible [

	| image |
	image := presenter.
	image
		image: (self formOf: Color red);
		autoScale: true.
	presenter := SpPresenter new
		             layout: (SpBoxLayout newTopToBottom
			              add: image expand: false;
			              yourself);
		             yourself.
	self openInSmallWindow.

	self assert: (backendForTest boundsOf: image adapter) height > 0
]

{ #category : 'tests' }
SpImageAdapterTest >> testChangingHelpAfterOpeningAffectsTheWidget [

	self adapter.
	presenter help: 'ALabel'.
	self assert: self adapter helpText equals: 'ALabel'
]

{ #category : 'tests' }
SpImageAdapterTest >> testChangingTheImageAfterDisablingAutoScale [

	presenter
		image: (self formOf: Color red);
		autoScale: true.
	self openInstance.

	presenter
		autoScale: false;
		image: (self formOf: Color blue).

	self assert: self shownColor equals: Color blue
]

{ #category : 'tests' }
SpImageAdapterTest >> testChangingTheImageAfterEnablingAutoScale [

	presenter image: (self formOf: Color red).
	self openInstance.

	presenter
		autoScale: true;
		image: (self formOf: Color blue).

	self assert: self shownColor equals: Color blue
]

{ #category : 'tests' }
SpImageAdapterTest >> testImageThatIsNotAutoScaledKeepsItsExtent [

	presenter image: (self formOf: Color red).
	self openInSmallWindow.

	self assert: (backendForTest extentShownByImage: self adapter) equals: 1000 @ 500
]

{ #category : 'building' }
SpImageAdapterTest >> testSettingAnImageSetsTheImage [

	self presenter image: self imageForm.
	backendForTest assertImage: self adapter image equals: self imageForm.

]

{ #category : 'building' }
SpImageAdapterTest >> testSettingAnImageSetsTheImageAndThrowsEvent [

	| happened |
	self presenter whenImageChangeDo: [ happened := true ].
	self presenter image: self imageForm.
	
	backendForTest assertImage: self adapter image equals: self imageForm.
	self assert: happened
]

{ #category : 'building' }
SpImageAdapterTest >> testSettingNilClearsTheImage [

	self presenter image: self imageForm.
	self presenter image: nil.
	
	backendForTest assertImage: self adapter image equals: nil.

]
