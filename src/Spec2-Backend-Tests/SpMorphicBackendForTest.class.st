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

{ #category : 'accessing' }
SpMorphicBackendForTest >> colorOfCodeStyle: aSymbol [

	^ self colorOfTextAttributes: (SHRBTextStyler initialTextAttributes at: aSymbol)
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> colorOfText: anAdapter at: anIndex [

	^ self colorOfTextAttributes: (anAdapter textWithStyle attributesAt: anIndex)
]

{ #category : 'private' }
SpMorphicBackendForTest >> colorOfTextAttributes: attributes [
	"A text without a color attribute has the color of its widget: I answer nil."

	^ attributes detect: [ :attribute | attribute class = TextColor ] ifFound: [ :attribute | attribute color ] ifNone: [ nil ]
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> colorShownByLabel: anAdapter [

	^ (self stringMorphOf: anAdapter) stringColor
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> columnTitlesOf: anAdapter [

	^ anAdapter columns collect: [ :column | column id ] as: Array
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

{ #category : 'accessing' }
SpMorphicBackendForTest >> fontFamilyShownByLabel: anAdapter [
	"A logical font keeps the name that was asked, even when the image does not have this font: the real font is the one that draws."

	^ (self stringMorphOf: anAdapter) fontToUse realFont familyName
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> fontSizeShownByLabel: anAdapter [

	^ (self stringMorphOf: anAdapter) fontToUse pixelSize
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

{ #category : 'accessing' }
SpMorphicBackendForTest >> linesShownByLabel: anAdapter [

	| widget |
	widget := anAdapter widget.
	^ widget paragraph lines collect: [ :line | widget text string copyFrom: line first to: line last ]
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> numberOfRedoableChangesOf: anAdapter [

	| undoManager |
	undoManager := self undoManagerOf: anAdapter.
	^ undoManager size - undoManager index
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> numberOfUndoableChangesOf: anAdapter [

	^ (self undoManagerOf: anAdapter) index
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

{ #category : 'private' }
SpMorphicBackendForTest >> stringMorphOf: anAdapter [
	"A wrapping label has its look in the attributes of its text. A StringMorph reads them from the first character."

	| widget |
	widget := anAdapter widget.
	widget isTextMorph ifFalse: [ ^ widget ].
	^ StringMorph new
		  color: widget color;
		  font: widget font;
		  contents: widget text;
		  yourself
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

	^ self stylesOf: (self stringMorphOf: anAdapter)
]

{ #category : 'accessing' }
SpMorphicBackendForTest >> textBottomShownByLabel: anAdapter [

	^ anAdapter widget paragraph lines last bottom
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

{ #category : 'private' }
SpMorphicBackendForTest >> undoManagerOf: anAdapter [

	^ anAdapter widget textArea editingState undoManager
]
