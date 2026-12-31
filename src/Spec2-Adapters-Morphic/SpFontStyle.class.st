"
# Font property (`SpFontStyle`)

Font properties control how a component (morph) with font will draw the text.
I keep this properties: 

- name: The font name (it needs to be available in the list of fonts, e.g. ""Source Code Pro"") 
- size: The font point size. It is optional: without it, a font given by its name has the size of the default font.
- bold: Font is bold? (boolean, default """"false"""")
- italic: Font is italic? (boolean, default """"false"""")

## Usage
The identifier of font in the stylesheet is `Font`.

```language=Javascript
Font { 
 	#name: ""Source Sans Pro"",  
	#size: 12,
	#bold: false,
	#italic: false
}
```

## Predefined fonts
User can also point to the fonts pre-defined (comming from Settings).
To do that, is enough to access the property `predefinedFont`, and value can be one of the list: 

- `#default`
- `#code`
- `#ballon`
- `#button`
- `#halo`
- `#list`
- `#menu`

**NOTE:** Using `predefinedFont` will meke any other Font property defined to be ignored.

```language=Javascript
Font { 
 	#predefinedFont: #code
}
```

"
Class {
	#name : 'SpFontStyle',
	#superclass : 'SpPropertyStyle',
	#instVars : [
		'predefinedFont',
		'name',
		'size',
		'italic',
		'bold',
		'color'
	],
	#classVars : [
		'ApplyDisplayScaleFactor',
		'FontCache'
	],
	#category : 'Spec2-Adapters-Morphic-StyleSheet',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'StyleSheet'
}

{ #category : 'private' }
SpFontStyle class >> addFontToCache: aFont [

	self fontCache add: aFont
]

{ #category : 'accessing' }
SpFontStyle class >> applyDisplayScaleFactor [

	^ ApplyDisplayScaleFactor ifNil: [ true ]
]

{ #category : 'accessing' }
SpFontStyle class >> applyDisplayScaleFactor: aBoolean [

	ApplyDisplayScaleFactor := aBoolean
]

{ #category : 'private' }
SpFontStyle class >> fontCache [

	^ FontCache ifNil: [ FontCache := WeakSet new ]
]

{ #category : 'ston-core' }
SpFontStyle class >> stonName [
	
	^ #Font
]

{ #category : 'private' }
SpFontStyle >> addFontToCache: aFont [

	self class addFontToCache: aFont
]

{ #category : 'private' }
SpFontStyle >> anyFontDecorator [
	
	^ color isNotNil 
		or: [ size isNotNil 
		or: [ bold isNotNil 
		or: [ italic isNotNil ] ] ]
]

{ #category : 'private' }
SpFontStyle >> applyDisplayScaleFactor [

	^ self class applyDisplayScaleFactor
]

{ #category : 'operations' }
SpFontStyle >> applyTo: aMorph [

	"not all morphs understand font, I need to verify it (which is not cool verifying a 
	 selector but other way would be to define #font: in Morph and I do not want that)"
	(aMorph respondsTo: #font:) ifFalse: [ ^ self ].
	
	self isReset 
		ifFalse: [ aMorph font: self definedFont ].
	
	self color ifNil: [ ^ self ].
	"Again, not all morphs understand #textColor: and I need to verify it is there."
	(aMorph respondsTo: #textColor:) ifFalse: [ ^ self ].
	aMorph textColor: self colorVariable valueAsColor
]

{ #category : 'accessing' }
SpFontStyle >> bold [

	^ self boldVariable value
]

{ #category : 'accessing' }
SpFontStyle >> bold: aBoolean [

	bold := aBoolean asStyleVariable
]

{ #category : 'accessing - variables' }
SpFontStyle >> boldVariable [

	^ self toVariable: bold
]

{ #category : 'private' }
SpFontStyle >> calculateDefinedFont [
	"LogicalFont instances are shared (see LogicalFont class>>#familyName:fallbackFamilyNames:pointSize:stretchValue:weightValue:slantValue:).
	 Ask for the right weight and slant instead of forcing them on the answered font: that would change the font
	 of every morph using it (e.g. the default font)."

	^ LogicalFont
		familyName: self calculateFontName
		fallbackFamilyNames: nil
		pointSize: self calculateFontSize
		stretchValue: LogicalFont stretchRegular
		weightValue: (self isBold
			ifTrue: [ LogicalFont weightBold ]
			ifFalse: [ LogicalFont weightRegular ])
		slantValue: (self isItalic
			ifTrue: [ LogicalFont slantItalic ]
			ifFalse: [ LogicalFont slantRegular ])
]

{ #category : 'private' }
SpFontStyle >> calculateFontName [
	| var |
	
	var := self nameVariable ifNil: [ ^ self obtainPredefinedFont familyName ].
	^ var isEnvironmentVariable 
		ifTrue: [ var familyName ] 
		ifFalse: [ var value ]
]

{ #category : 'private' }
SpFontStyle >> calculateFontSize [
	
	self sizeVariable ifNotNil: [ :aVariable |
		aVariable value ifNotNil: [ 
			^ self scaledSize ] ].
	self nameVariable ifNotNil: [ :aVariable |
		aVariable isEnvironmentVariable ifTrue: [ 
			^ aVariable pointSize ] ].

	^ self obtainPredefinedFont pointSize
]

{ #category : 'accessing' }
SpFontStyle >> color [
  "This is meant to set the text color.
	This property can be expressed as 
	- a STON map: ==Color { #red : 1., #green : 0, #blue : 0, #alpha : 1 }==
	- a named selector: ==#red==
	- an hex string: =='FF0000'=="

	^ self colorVariable value
]

{ #category : 'accessing' }
SpFontStyle >> color: aColorOrSymbol [

	color := aColorOrSymbol asStyleVariable
]

{ #category : 'accessing - variables' }
SpFontStyle >> colorVariable [
  "This is meant to set the text color.
	This property can be expressed as 
	- a STON map: ==Color { #red : 1., #green : 0, #blue : 0, #alpha : 1 }==
	- a named selector: ==#red==
	- an hex string: =='FF0000'=="

	^ self toVariable: color
]

{ #category : 'private' }
SpFontStyle >> definedFont [
	| definedFont |

	(self predefinedFont isNotNil and: [ self anyFontDecorator not ]) ifTrue: [ 
		^ self obtainPredefinedFont  ].

	self withCachedFontDo: [ :aFont | ^ aFont ].
	
	definedFont := self calculateDefinedFont.
	self addFontToCache: definedFont.
	^ definedFont
]

{ #category : 'private' }
SpFontStyle >> displayScaleFactor [

	^ self applyDisplayScaleFactor
		ifTrue: [ self currentWorld displayScaleFactor ]
		ifFalse: [ 1 ]
]

{ #category : 'private' }
SpFontStyle >> hasPredefinedFont [

	^ self predefinedFont isNotNil
]

{ #category : 'testing' }
SpFontStyle >> isBold [
	"property may be nil, we verify with strict comparisson"
	
	^ self boldVariable value == true
]

{ #category : 'testing' }
SpFontStyle >> isItalic [
	"property may be nil, we verify with strict comparisson"
	
	^ self italicVariable value == true 
]

{ #category : 'testing' }
SpFontStyle >> isReset [

	^ name isNotNil and: [ name isResetVariable ]
]

{ #category : 'accessing' }
SpFontStyle >> italic [

	^ self italicVariable value
]

{ #category : 'accessing' }
SpFontStyle >> italic: aBoolean [

	italic := aBoolean asStyleVariable
]

{ #category : 'accessing - variables' }
SpFontStyle >> italicVariable [

	^ italic
]

{ #category : 'operations' }
SpFontStyle >> mergeWith: otherProperty [
	| merged |

	merged := super mergeWith: otherProperty.

	"Ensure predefined font will be overriden even if nil."
	otherProperty name 
		ifNotNil: [
			merged 
				writeSlotNamed: 'predefinedFont' value: nil;
				writeSlotNamed: 'name' value: (otherProperty readSlotNamed: 'name') ].
		
	^ merged
]

{ #category : 'accessing' }
SpFontStyle >> name [

	^ self nameVariable value
]

{ #category : 'accessing' }
SpFontStyle >> name: aString [

	name := aString asStyleVariable
]

{ #category : 'accessing - variables' }
SpFontStyle >> nameVariable [

	^ self toVariable: name
]

{ #category : 'private' }
SpFontStyle >> obtainPredefinedFont [
	"Answer the default font when the style does not name a predefined one."

	self hasPredefinedFont ifFalse: [ ^ StandardFonts defaultFont ].
	^ StandardFonts perform: (self predefinedFont value, 'Font') asSymbol
]

{ #category : 'accessing' }
SpFontStyle >> predefinedFont [

	^ predefinedFont
]

{ #category : 'accessing' }
SpFontStyle >> predefinedFont: aSymbol [

	predefinedFont := aSymbol
]

{ #category : 'accessing' }
SpFontStyle >> scaledSize [

	^ self applyDisplayScaleFactor
		ifTrue: [ self sizeVariable scaledValue ]
		ifFalse: [ self sizeVariable nonscaledValue ]
]

{ #category : 'accessing' }
SpFontStyle >> size [

	^ self sizeVariable value
]

{ #category : 'accessing' }
SpFontStyle >> size: aNumber [

	size := aNumber asStyleVariable
]

{ #category : 'accessing - variables' }
SpFontStyle >> sizeVariable [

	^ size
]

{ #category : 'private' }
SpFontStyle >> withCachedFontDo: aBlock [

	self class fontCache 
		detect: [ :each | 
			each familyName = self calculateFontName 
				and: [ each pointSize = self calculateFontSize 
				and: [ each isBold = self isBold
				and: [ each isItalic = self isItalic ] ] ] ]
		ifFound: aBlock
]
