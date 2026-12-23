"
I show the text of a `SpLabelPresenter` or of a `SpLinkPresenter` that wraps (see `SpLabelPresenter>>#beWrap`).
A `LabelMorph` draws one line. A `TextMorph` wraps, but lets the user type into it, and a locked one loses its tooltip and mouse events. So I am a `TextMorph` that cannot be edited: a click does not give me the keyboard focus, I show no text cursor when I have it, and I handle keys and clicks only through my event handler.
"
Class {
	#name : 'SpWrappingLabelMorph',
	#superclass : 'TextMorph',
	#category : 'Spec2-Adapters-Morphic-Support',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Support'
}

{ #category : 'accessing' }
SpWrappingLabelMorph >> contents: aStringOrText [
	"TextMorph>>#contents: stops wrapping (see #contentsAsIs:). I always wrap."

	^ self contentsWrapped: aStringOrText
]

{ #category : 'geometry' }
SpWrappingLabelMorph >> extent: aPoint [
	"A new width changes my height (more or fewer lines): lay out my owner again, once its current layout is done."

	| previousHeight |
	previousHeight := self height.
	super extent: aPoint.
	self height = previousHeight ifTrue: [ ^ self ].

	self defer: [ self layoutChanged ]
]

{ #category : 'layout' }
SpWrappingLabelMorph >> fitContents [

	self fit
]

{ #category : 'testing' }
SpWrappingLabelMorph >> fitsHeightToContents [
	"My height is the height of my lines at my current width"

	^ true
]

{ #category : 'accessing' }
SpWrappingLabelMorph >> font: aFont [
	"Another font changes my lines, so compose them again"

	super font: aFont.
	self releaseParagraph.
	self fit
]

{ #category : 'event handling' }
SpWrappingLabelMorph >> handlesKeyboard: evt [
	"As Morph>>#handlesKeyboard:, which TextMorph overrides to edit its text"

	self eventHandler ifNotNil: [ :anEventHandler | ^ anEventHandler handlesKeyboard: evt ].
	^ false
]

{ #category : 'event handling' }
SpWrappingLabelMorph >> handlesMouseDown: evt [
	"As Morph>>#handlesMouseDown:, which TextMorph overrides to edit its text"

	self eventHandler ifNotNil: [ :anEventHandler | ^ anEventHandler handlesMouseDown: evt ].
	^ false
]

{ #category : 'initialization' }
SpWrappingLabelMorph >> initialize [

	super initialize.
	self wrapFlag: true.
	"The shortcuts of a TextMorph edit its text, and take the place of the ones of the presenters"
	self detachKeymapCategory: #TextMorph
]

{ #category : 'event handling' }
SpWrappingLabelMorph >> keyStroke: evt [
	"Unlike a TextMorph, do not edit my text"

	
]

{ #category : 'event handling' }
SpWrappingLabelMorph >> keyboardFocusChange: aBoolean [
	"As Morph>>#keyboardFocusChange:, which TextMorph overrides to show a cursor in its text"

	self announceKeyboardFocusChange: aBoolean
]

{ #category : 'layout' }
SpWrappingLabelMorph >> minExtent [
	"At my current width I need all my lines: an owner that shrink-wraps must not make me shorter."

	^ super minExtent max: 0 @ self height
]

{ #category : 'event handling' }
SpWrappingLabelMorph >> mouseDown: evt [
	"Unlike a TextMorph, do not take the keyboard focus nor open the text editing menu."

	
]
