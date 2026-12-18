Class {
	#name : 'SpAbstractDecoratedTextAdapterTest',
	#superclass : 'SpAbstractAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'testing' }
SpAbstractDecoratedTextAdapterTest class >> isAbstract [

	^ self == SpAbstractDecoratedTextAdapterTest
]

{ #category : 'accessing' }
SpAbstractDecoratedTextAdapterTest >> decoratedObject [
	"Answer the presenter or the column that receives the display blocks."

	^ presenter
]

{ #category : 'accessing' }
SpAbstractDecoratedTextAdapterTest >> shownStyles [
	"Answer a set of #bold, #italic, #strikethrough and #underline."

	^ backendForTest stylesInFirstRowOf: self adapter
]

{ #category : 'tests' }
SpAbstractDecoratedTextAdapterTest >> testDisplayBold [

	self decoratedObject displayBold: [ true ].
	self assertCollection: self shownStyles hasSameElements: #( bold )
]

{ #category : 'tests' }
SpAbstractDecoratedTextAdapterTest >> testDisplayItalic [

	self decoratedObject displayItalic: [ true ].
	self assertCollection: self shownStyles hasSameElements: #( italic )
]

{ #category : 'tests' }
SpAbstractDecoratedTextAdapterTest >> testDisplaySeveralStyles [

	self decoratedObject
		displayBold: [ true ];
		displayItalic: [ false ];
		displayUnderline: [ true ];
		displayStrikethrough: [ true ].
	self assertCollection: self shownStyles hasSameElements: #( bold underline strikethrough )
]

{ #category : 'tests' }
SpAbstractDecoratedTextAdapterTest >> testDisplayStrikethrough [

	self decoratedObject displayStrikethrough: [ true ].
	self assertCollection: self shownStyles hasSameElements: #( strikethrough )
]

{ #category : 'tests' }
SpAbstractDecoratedTextAdapterTest >> testDisplayUnderline [

	self decoratedObject displayUnderline: [ true ].
	self assertCollection: self shownStyles hasSameElements: #( underline )
]

{ #category : 'tests' }
SpAbstractDecoratedTextAdapterTest >> testNoStyleByDefault [

	self assertEmpty: self shownStyles
]
