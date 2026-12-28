Class {
	#name : 'SpFontStyleTest',
	#superclass : 'SpBaseTest',
	#category : 'Spec2-Adapters-Morphic-Tests',
	#package : 'Spec2-Adapters-Morphic-Tests'
}

{ #category : 'private' }
SpFontStyleTest >> fontOfLabelWithStyle: aString [
	"Open a label with the style sheet written in aString and answer its font."

	| label window |
	label := SpLabelPresenter newApplication: (self application
			         styleSheet: (SpStyleVariableSTONReader fromString: aString);
			         yourself).
	label label: 'A label'.
	window := label open.
	^ [ label adapter widget font ] ensure: [ window close ]
]

{ #category : 'tests' }
SpFontStyleTest >> testBoldFontDoesNotChangeSharedRegularFont [

	| style regularFont boldFont |
	style := SpFontStyle new
		name: StandardFonts defaultFont familyName;
		size: 13;
		bold: true;
		yourself.
	"A regular font with the same family and size, shared through LogicalFont registry"
	regularFont := LogicalFont
		familyName: style name
		pointSize: style scaledSize.

	boldFont := style definedFont.

	self assert: boldFont isBold.
	self deny: regularFont isBold
]

{ #category : 'tests' }
SpFontStyleTest >> testFontWithOnlyBoldIsTheDefaultFontInBold [

	| defaultFont font |
	defaultFont := StandardFonts defaultFont.

	font := self fontOfLabelWithStyle: '.application [ Font { #bold : true } ]'.

	self assert: font familyName equals: defaultFont familyName.
	self assert: font pointSize equals: defaultFont pointSize.
	self assert: font isBold.
	self deny: font isItalic
]

{ #category : 'tests' }
SpFontStyleTest >> testFontWithOnlyItalicIsTheDefaultFontInItalic [

	| defaultFont font |
	defaultFont := StandardFonts defaultFont.

	font := self fontOfLabelWithStyle: '.application [ Font { #italic : true } ]'.

	self assert: font familyName equals: defaultFont familyName.
	self assert: font pointSize equals: defaultFont pointSize.
	self assert: font isItalic.
	self deny: font isBold
]

{ #category : 'tests' }
SpFontStyleTest >> testFontWithoutNameIsNotMixedInTheCacheWithAFontOfNilName [

	| nilNameFont font |
	"The cache is weak: the variable keeps this font in it"
	nilNameFont := SpFontStyle new
		               name: nil;
		               size: 13;
		               bold: true;
		               definedFont.

	font := SpFontStyle new
		        predefinedFont: #code;
		        size: 13;
		        bold: true;
		        definedFont.

	self assert: nilNameFont familyName isNil.
	self assert: font familyName equals: StandardFonts codeFont familyName
]

{ #category : 'tests' }
SpFontStyleTest >> testFontWithoutSizeHasTheDefaultSize [

	| font |
	font := self fontOfLabelWithStyle: '.application [ Font { #name : "Source Code Pro" } ]'.

	self assert: font familyName equals: 'Source Code Pro'.
	self assert: font pointSize equals: StandardFonts defaultFont pointSize
]

{ #category : 'tests' }
SpFontStyleTest >> testFontWithoutSizeHasTheDefaultSizeWithAnotherDisplayScale [

	| scale |
	scale := WorldMorph displayScaleFactor.
	[
	WorldMorph displayScaleFactor: scale * 2.
	#( '.application [ Font { #name : "Source Code Pro" } ]'
	   '.application [ Font { #bold : true } ]'
	   '.application [ Font { #italic : true } ]' ) do: [ :style |
		self assert: (self fontOfLabelWithStyle: style) pointSize equals: StandardFonts defaultFont pointSize ] ] ensure: [
		WorldMorph displayScaleFactor: scale ]
]

{ #category : 'tests' }
SpFontStyleTest >> testFontWithoutSizeIsNotMixedInTheCacheWithAFontWithSize [

	| defaultSize styleWithSize styleWithoutSize |
	defaultSize := StandardFonts defaultFont pointSize.
	styleWithSize := SpFontStyle new
		                 name: 'Source Code Pro';
		                 size: defaultSize + 7;
		                 yourself.
	styleWithoutSize := SpFontStyle new
		                    name: 'Source Code Pro';
		                    yourself.

	"The second time, both fonts are in the cache"
	2 timesRepeat: [
		self assert: styleWithSize definedFont pointSize equals: defaultSize + 7.
		self assert: styleWithoutSize definedFont pointSize equals: defaultSize ]
]

{ #category : 'tests' }
SpFontStyleTest >> testItalicFontDoesNotChangeSharedRegularFont [

	| style regularFont italicFont |
	style := SpFontStyle new
		name: StandardFonts defaultFont familyName;
		size: 13;
		italic: true;
		yourself.
	"A regular font with the same family and size, shared through LogicalFont registry"
	regularFont := LogicalFont
		familyName: style name
		pointSize: style scaledSize.

	italicFont := style definedFont.

	self assert: italicFont isItalic.
	self deny: regularFont isItalic
]

{ #category : 'tests' }
SpFontStyleTest >> testResetFont [

	| styleSheet app presenter font |
	font := LogicalFont familyName: 'Source Code Pro' pointSize: 52.

	styleSheet := SpStyleVariableSTONReader fromString: ' 
.application [
	Font { #name : EnvironmentFont(#default) },	
	.morph [ Font { #name : Reset } ] ] '.


	app := SpApplication new.
	app styleSheet: styleSheet.

	presenter := SpMorphPresenter new
		             application: app;
		             yourself.

	presenter morph: (RubScrolledTextMorph new
			 setText:
				 ('foo' asText addAttribute: (TextFontReference toFont: font));
			 in: [ :this | this textArea readOnly: true ];
			 yourself).

	presenter build.

	self
		assert: (presenter morph text fontAt: 1) familyName
		equals: font familyName.
	self
		assert: (presenter morph text fontAt: 1) pointSize
		equals: font pointSize
]
