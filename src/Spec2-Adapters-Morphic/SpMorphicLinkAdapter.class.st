"
I am the adapter used to bridge a LinkPresenter and a morph.
I show a link as a label that reacts to the mouse: in a `StringMorph`, or in a `SpWrappingLabelMorph` when the presenter wraps (see `SpLinkPresenter>>#beWrap`).
"
Class {
	#name : 'SpMorphicLinkAdapter',
	#superclass : 'SpMorphicLabelAdapter',
	#category : 'Spec2-Adapters-Morphic-Base',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpMorphicLinkAdapter >> action [

	^ self model action
]

{ #category : 'factory' }
SpMorphicLinkAdapter >> buildWidget [

	self presenter whenLabelChangedDo: [ widget contents: self getLabelText ].
	self presenter whenWrapChangedDo: [ self replaceWidget ].

	^ self newWidget
]

{ #category : 'emulating' }
SpMorphicLinkAdapter >> clicked [

	self
		sendMouseDownEvent: MouseButtonEvent redButton;
		sendMouseUpEvent: MouseButtonEvent redButton
]

{ #category : 'accessing' }
SpMorphicLinkAdapter >> enabled: aBoolean [

	self widgetDo: [ :aMorph | aMorph color: self textColor ]
]

{ #category : 'private' }
SpMorphicLinkAdapter >> getLabelText [

	^ self presenter label ifNil: [ '' ] ifNotNil: [ :aString | aString localizedForPresenter: self presenter ]
]

{ #category : 'event handling' }
SpMorphicLinkAdapter >> mouseDown: anEvent from: aMorph [

	self enabled ifFalse: [ ^ self ].
	aMorph color: self urlDuringClickColor
]

{ #category : 'event handling' }
SpMorphicLinkAdapter >> mouseEnter: anEvent from: aMorph [

	self enabled ifFalse: [ ^ self ].
	aMorph color: self urlHoverColor.
	self currentHand showTemporaryCursor: Cursor webLink
]

{ #category : 'event handling' }
SpMorphicLinkAdapter >> mouseLeave: anEvent from: aMorph [

	aMorph color: self textColor.
	self currentHand showTemporaryCursor: nil
]

{ #category : 'event handling' }
SpMorphicLinkAdapter >> mouseUp: anEvent from: aMorph [

	self enabled ifFalse: [ ^ self ].
	aMorph color: self urlHoverColor.
	self action value
]

{ #category : 'factory' }
SpMorphicLinkAdapter >> newWidget [
	"Since Pharo does not yet have a real morph for URL, I create my own. Maybe later we will have real links in Morphic?"

	| linkMorph |
	linkMorph := self presenter isWrap ifTrue: [ SpWrappingLabelMorph new ] ifFalse: [ StringMorph new ].
	^ linkMorph
		  contents: self getLabelText;
		  dragEnabled: self dragEnabled;
		  dropEnabled: self dropEnabled;
		  vResizing: #shrinkWrap;
		  hResizing: #spaceFill;
		  setBalloonText: self getHelpText;
		  color: self textColor;
		  on: #mouseEnter send: #mouseEnter:from: to: self;
		  on: #mouseLeave send: #mouseLeave:from: to: self;
		  on: #mouseDown send: #mouseDown:from: to: self;
		  on: #mouseUp send: #mouseUp:from: to: self;
		  yourself
]

{ #category : 'updating' }
SpMorphicLinkAdapter >> replaceWidget [
	"Unlike a label, a link can have the keyboard focus"

	| hadFocus |
	hadFocus := widget hasKeyboardFocus.
	super replaceWidget.
	hadFocus ifTrue: [ self takeKeyboardFocus ]
]

{ #category : 'accessing - colors' }
SpMorphicLinkAdapter >> textColor [

	^ self enabled ifTrue: [ self urlColor ] ifFalse: [ self theme disabledTextColor ]
]

{ #category : 'accessing - colors' }
SpMorphicLinkAdapter >> urlColor [

	^ self color ifNil: [ self theme urlColor ]
]

{ #category : 'accessing - colors' }
SpMorphicLinkAdapter >> urlDuringClickColor [

	^ self urlHoverColor darker
]

{ #category : 'accessing - colors' }
SpMorphicLinkAdapter >> urlHoverColor [

	^ self urlColor darker
]
