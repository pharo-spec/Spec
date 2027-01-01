Class {
	#name : 'SpLinkAdapterTest',
	#superclass : 'SpAbstractWidgetAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpLinkAdapterTest >> classToTest [

	^ SpLinkPresenter
]

{ #category : 'initialization' }
SpLinkAdapterTest >> initializeTestedInstance [

	presenter label: 'A long link that cannot fit on one line in a narrow window'
]

{ #category : 'tests' }
SpLinkAdapterTest >> testBeNotWrapAfterOpeningShowsOneLine [

	presenter beWrap.
	self openInstance.
	self window resize: 150 @ 300.

	presenter beNotWrap.

	self assert: self adapter numberOfLines equals: 1
]

{ #category : 'tests' }
SpLinkAdapterTest >> testBeWrapAfterOpeningShowsSeveralLines [

	self openInstance.
	self window resize: 150 @ 300.
	self assert: self adapter numberOfLines equals: 1.

	presenter beWrap.

	self assert: self adapter numberOfLines > 1
]

{ #category : 'tests' }
SpLinkAdapterTest >> testChangingTheLabelAfterBeWrapAffectsTheWidget [

	self openInstance.
	presenter beWrap.

	presenter label: 'Other'.

	self assert: self adapter label equals: 'Other'
]

{ #category : 'tests' }
SpLinkAdapterTest >> testClickOnADisabledLinkDoesNotPerformItsAction [

	| clicks |
	clicks := 0.
	presenter
		action: [ clicks := clicks + 1 ];
		enabled: false.

	self emulateLeftClick.

	self assert: clicks equals: 0
]

{ #category : 'tests' }
SpLinkAdapterTest >> testClickOnAWrappingLinkPerformsItsAction [

	| clicks |
	clicks := 0.
	presenter
		action: [ clicks := clicks + 1 ];
		beWrap.

	self emulateLeftClick.

	self assert: clicks equals: 1
]

{ #category : 'tests' }
SpLinkAdapterTest >> testClickPerformsTheAction [

	| clicks |
	clicks := 0.
	presenter action: [ clicks := clicks + 1 ].

	self emulateLeftClick.

	self assert: clicks equals: 1
]

{ #category : 'tests' }
SpLinkAdapterTest >> testWrappingLinkShowsSeveralLines [

	| textThatNeverFits |
	textThatNeverFits := String streamContents: [ :stream | 20 timesRepeat: [ stream nextPutAll: 'a link too long for any window ' ] ].
	presenter
		label: textThatNeverFits;
		beWrap.

	self assert: self adapter numberOfLines > 1
]
