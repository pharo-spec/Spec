"
I am for a `StringMorph` that is given less room than its text: I draw the beginning of the text followed by ""..."", as much as fits in its width. Its contents stay the whole text.
The cells of an ellipsized table column (`SpEllipsizedStringMorph`) and ellipsized labels (`SpEllipsizedLabelMorph`) use me.
"
Trait {
	#name : 'SpTEllipsizedString',
	#category : 'Spec2-Adapters-Morphic-Support',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Support'
}

{ #category : 'drawing' }
SpTEllipsizedString >> drawOn: aCanvas [
	"As StringMorph>>#drawOn:, with the contents that fit.
	My emphasis holds one bit per style of my text: bold, italic, underlined... (see TextEmphasis)."

	| isUnderlined isStruckOut |
	isUnderlined := self emphasis anyMask: TextEmphasis underlined emphasisCode.
	isStruckOut := self emphasis anyMask: TextEmphasis struckOut emphasisCode.
	aCanvas
		fillRectangle: self bounds fillStyle: self backgroundColor;
		drawString: self shownContents
		in: self stringBounds
		font: self fontToUse
		color: self stringColor
		underline: isUnderlined
		underlineColor: self underlineColor
		strikethrough: isStruckOut
		strikethroughColor: self strikethroughColor
]

{ #category : 'private' }
SpTEllipsizedString >> ellipsizedTo: anInteger [

	^ (self contents first: anInteger) , '...'
]

{ #category : 'private' }
SpTEllipsizedString >> fits: aString [

	^ (self fontToUse widthOfString: aString) <= self width
]

{ #category : 'accessing' }
SpTEllipsizedString >> shownContents [
	"My contents, or as much of their beginning as fits in my width, followed by '...'
	A binary search, as the text of a cell can be very long."

	(self fits: self contents) ifTrue: [ ^ self contents ].

	^ self ellipsizedTo: ((1 to: self contents size)
		   findBinaryIndex: [ :size |
			   (self fits: (self ellipsizedTo: size))
				   ifTrue: [ 1 ]
				   ifFalse: [ -1 ] ]
		   do: [ :size | size ]
		   ifNone: [ :lower :upper | lower ])
]

{ #category : 'accessing' }
SpTEllipsizedString >> textWidth [
	"The width of my whole text."

	^ self fontToUse widthOfString: self contents
]
