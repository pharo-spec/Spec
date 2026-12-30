Class {
	#name : 'SpDecoratedLabelAdapterTest',
	#superclass : 'SpAbstractDecoratedTextAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'helpers' }
SpDecoratedLabelAdapterTest >> addStyleWith: aString [
	"Open the label and give it a style with the properties of aString, for example 'Draw { #color : #red }'."

	self openInstance.
	presenter application addStyleSheetFromString: '.application [ .label [ .forTest [ ' , aString , ' ] ] ]'.
	presenter addStyle: 'forTest'
]

{ #category : 'accessing' }
SpDecoratedLabelAdapterTest >> classToTest [

	^ SpLabelPresenter
]

{ #category : 'initialization' }
SpDecoratedLabelAdapterTest >> initializeTestedInstance [

	presenter label: 'Text'
]

{ #category : 'accessing' }
SpDecoratedLabelAdapterTest >> shownColor [

	^ backendForTest colorShownByLabel: self adapter
]

{ #category : 'accessing' }
SpDecoratedLabelAdapterTest >> shownStyles [

	^ backendForTest stylesShownByLabel: self adapter
]

{ #category : 'tests' }
SpDecoratedLabelAdapterTest >> testDisplayColorFollowsTheText [

	presenter displayColor: [ :text | text = 'Error' ifTrue: [ Color red ] ifFalse: [ Color green ] ].
	self assert: self shownColor equals: Color green.

	presenter label: 'Error'.
	self assert: self shownColor equals: Color red
]

{ #category : 'tests' }
SpDecoratedLabelAdapterTest >> testDisplayColorIsShownOnlyWhenTheLabelIsEnabled [

	presenter displayColor: [ Color red ].
	self openInstance.

	presenter enabled: false.
	self deny: self shownColor equals: Color red.

	presenter enabled: true.
	self assert: self shownColor equals: Color red
]

{ #category : 'tests' }
SpDecoratedLabelAdapterTest >> testDisplayUnderlineFollowsTheText [

	presenter displayUnderline: [ :text | text = 'Important' ].
	self assertEmpty: self shownStyles.

	presenter label: 'Important'.
	self assertCollection: self shownStyles hasSameElements: #( underline ).

	presenter label: 'Text'.
	self assertEmpty: self shownStyles
]

{ #category : 'tests' }
SpDecoratedLabelAdapterTest >> testStyleGivesTheBackgroundOfTheLabel [

	self addStyleWith: 'Draw { #backgroundColor : #green }'.
	self assert: self adapter backgroundColor equals: Color green
]

{ #category : 'tests' }
SpDecoratedLabelAdapterTest >> testStyleGivesTheColorOfTheText [

	self addStyleWith: 'Draw { #color : #red }'.
	self assert: self shownColor equals: Color red
]

{ #category : 'tests' }
SpDecoratedLabelAdapterTest >> testStyleGivesTheFontFamilyOfTheText [
	"With Morphic, a style that names a font must give its size too."

	self addStyleWith: 'Font { #name : "Source Code Pro", #size : 10 }'.
	self assert: (backendForTest fontFamilyShownByLabel: self adapter) equals: 'Source Code Pro'
]

{ #category : 'tests' }
SpDecoratedLabelAdapterTest >> testStyleGivesTheSizeOfTheTextUntilItIsRemoved [

	| sizeWithoutStyle |
	sizeWithoutStyle := backendForTest fontSizeShownByLabel: self adapter.
	self addStyleWith: 'Font { #size : 30 }'.
	self assert: (backendForTest fontSizeShownByLabel: self adapter) > sizeWithoutStyle.

	presenter removeStyle: 'forTest'.
	self assert: (backendForTest fontSizeShownByLabel: self adapter) equals: sizeWithoutStyle
]
