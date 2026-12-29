Class {
	#name : 'SpMorphicBackendForTest',
	#superclass : 'SpAbstractBackendForTest',
	#traits : 'SpTMorphicUIRedrawer',
	#classTraits : 'SpTMorphicUIRedrawer classTrait',
	#instVars : [
		'app'
	],
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'asserting' }
SpMorphicBackendForTest >> assertHasHeader: anAdapter [
	self waitUntilUIRedrawed.

	self assert: (anAdapter widget instVarNamed: #showColumnHeaders)
]

{ #category : 'asserting' }
SpMorphicBackendForTest >> assertIcon: anAlphaImageMorph equals: aForm [ 
	
	self assert: (anAlphaImageMorph ifNotNil: [ :aMorph | aMorph form ]) = aForm
]

{ #category : 'testing' }
SpMorphicBackendForTest >> assertImage: actual equals: expected [ 
	
	(expected isNil and: [ actual isNil or: [actual width = 1 and: [ actual height =1 ]] ]) ifTrue: [ ^ self ].
	
	self assert: actual width = expected width.
	self assert: actual height = expected height.	
	self assert: actual bits = expected bits.		
]

{ #category : 'asserting' }
SpMorphicBackendForTest >> assertList: anAdapter displayItems: aCollection [ 
	
	| tableContainer tableRowContents |
	
	self waitUntilUIRedrawed.
	
	tableContainer := anAdapter widget submorphs first.
	tableRowContents := tableContainer submorphs collect: [ :row | 
		| cell |
		cell := row submorphs first.
		(cell submorphs detect: [:e | e isKindOf: StringMorph]) contents ].
	
	self assert: tableRowContents first = aCollection first.
	self assert: tableRowContents second = aCollection second.
	self assert: tableRowContents third = aCollection third.
]

{ #category : 'asserting' }
SpMorphicBackendForTest >> assertListHeaderOf: anAdapter equals: aCollection [ 

	| tableContainer tableRowMorph cells |
	
	self waitUntilUIRedrawed.
	
	tableContainer := anAdapter widget submorphs first.
	tableRowMorph := tableContainer submorphs first.
	cells := tableRowMorph submorphs.
	
	self assert: (cells collect: [ :c | c submorphs first contents]) asArray = aCollection asArray
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> boundsOf: anAdapter [

	^ anAdapter widget bounds
]

{ #category : 'testing' }
SpMorphicBackendForTest >> canChangeFonts [
	
	^ true
]

{ #category : 'emulating' }
SpMorphicBackendForTest >> clickFirstRowAndColumn: anAdapter [ 

	self waitUntilUIRedrawed.
	
	anAdapter widget mouseDown: (MouseEvent new
		setHand: HandMorph new;
		setPosition: anAdapter widget submorphs first submorphs first bounds center;
		yourself).

]

{ #category : 'asserting' }
SpMorphicBackendForTest >> denyHasHeader: anAdapter [ 

	| tableContainer |
	self waitUntilUIRedrawed.

	tableContainer := anAdapter widget submorphs first.
	self assert: tableContainer submorphs size = 3
]

{ #category : 'simulating' }
SpMorphicBackendForTest >> doubleClickFirstRowAndColumn: anAdapter [ 
	| event position |

	self waitUntilUIRedrawed.

	position := anAdapter widget submorphs first submorphs first bounds center.
	event := MouseButtonEvent new
		setType: #mouseDown
			position: position 
			buttons: 0
			hand: HandMorph new; 
		yourself.
		
	"simulating double click means send one mouseDown: and one double-click because 
	 when doing a real one, we always receive the first click then the one we want."
	anAdapter widget 
		mouseDown: event;
		doubleClick: event
]

{ #category : 'private' }
SpMorphicBackendForTest >> drawAndLayOut: aMorph [

	aMorph
		imageForm;
		fullBounds
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> extentShownByImage: anAdapter [

	^ anAdapter widget scaledImage extent
]

{ #category : 'initialization' }
SpMorphicBackendForTest >> initialize [
	super initialize.
	self initializeSemaphore
]

{ #category : 'testing' }
SpMorphicBackendForTest >> layOutWindowOf: aTest [
	"Twice: when the width of a wrapping label changes, its height may change too, and it asks its owner to lay out again in the next UI cycle."

	aTest window adapter widget fullBounds.
	self waitUntilUIRedrawed.
	aTest window adapter widget fullBounds
]

{ #category : 'opening' }
SpMorphicBackendForTest >> openInstanceOf: aTest [

	aTest window ifNil: [ 
		aTest presenter application: app.
		aTest window: aTest presenter open ].

	self waitUntilUIRedrawed
]

{ #category : 'running' }
SpMorphicBackendForTest >> runTest: aBlock [
	app := SpApplication new.
	app useBackend: #Morphic.
	aBlock value
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> stylesInFirstRowOf: anAdapter [

	self drawAndLayOut: anAdapter widget.
	^ self stylesOf: ((anAdapter widget container exposedRows at: 1) allMorphs detect: [ :each | each isKindOf: StringMorph ])
]

{ #category : 'private' }
SpMorphicBackendForTest >> stylesOf: aStringMorph [

	| styles |
	styles := {
		          (#bold -> TextEmphasis bold).
		          (#italic -> TextEmphasis italic).
		          (#strikethrough -> TextEmphasis struckOut).
		          (#underline -> TextEmphasis underlined) } asDictionary.
	^ (styles select: [ :each | aStringMorph emphasis anyMask: each emphasisCode ]) keys
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> stylesShownByLabel: anAdapter [

	^ self stylesOf: anAdapter widget
]

{ #category : 'private' }
SpMorphicBackendForTest >> textShownBy: aStringMorph [
	"The contents of an ellipsized morph are its whole text, even when it shows only a part of it."

	^ (aStringMorph isKindOf: SpEllipsizedStringMorph)
		  ifTrue: [ aStringMorph shownContents ]
		  ifFalse: [ aStringMorph contents asString ]
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> textShownByLabel: anAdapter [

	^ (anAdapter widget isKindOf: SpEllipsizedLabelMorph)
		  ifTrue: [ anAdapter widget shownContents ]
		  ifFalse: [ anAdapter widget contents asString ]
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> textsInFirstRowOf: anAdapter [

	| firstRow textMorphs fromLeftToRight |
	self drawAndLayOut: anAdapter widget.
	firstRow := anAdapter widget container exposedRows at: 1.
	textMorphs := firstRow allMorphs select: [ :each | each isKindOf: StringMorph ].
	fromLeftToRight := textMorphs sorted: [ :one :another | one left <= another left ].
	^ fromLeftToRight collect: [ :each | self textShownBy: each ]
]
