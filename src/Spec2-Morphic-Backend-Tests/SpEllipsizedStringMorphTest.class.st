Class {
	#name : 'SpEllipsizedStringMorphTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'helpers' }
SpEllipsizedStringMorphTest >> longText [

	^ 'aTextThatIsMuchTooLongToFitInTheNarrowColumnOfATable'
]

{ #category : 'tests' }
SpEllipsizedStringMorphTest >> testContentsStayTheWholeText [

	| morph halfTheText |
	morph := SpEllipsizedStringMorph new contents: self longText.
	halfTheText := (self widthOf: self longText in: morph) // 2.
	morph width: halfTheText.

	self assert: morph contents equals: self longText
]

{ #category : 'tests' }
SpEllipsizedStringMorphTest >> testKeepsTheStyleOfItsText [

	| morph halfTheText |
	morph := SpEllipsizedStringMorph new contents: (self longText asText
		          addAttribute: TextEmphasis bold;
		          addAttribute: (TextColor color: Color red);
		          yourself).
	halfTheText := (self widthOf: self longText in: morph) // 2.
	morph width: halfTheText.

	self assert: morph fontToUse isBold.
	self assert: morph color equals: Color red.
	self assert: (morph shownContents endsWith: '...')
]

{ #category : 'tests' }
SpEllipsizedStringMorphTest >> testTextThatFitsIsAligned [

	| morph textWidth roomLeft |
	morph := SpEllipsizedStringMorph new contents: 'short'.
	textWidth := self widthOf: 'short' in: morph.
	roomLeft := textWidth.
	morph width: textWidth + roomLeft.

	self assert: morph stringBounds left equals: morph left.
	morph alignment: TextAlignment rightFlush.
	self assert: morph stringBounds left equals: morph left + roomLeft.
	morph alignment: TextAlignment centered.
	self assert: morph stringBounds left equals: morph left + (roomLeft // 2)
]

{ #category : 'tests' }
SpEllipsizedStringMorphTest >> testTextThatFitsIsShownWhole [

	| morph roomForTwiceTheText |
	morph := SpEllipsizedStringMorph new contents: 'short'.
	roomForTwiceTheText := 2 * (self widthOf: 'short' in: morph).
	morph width: roomForTwiceTheText.

	self assert: morph shownContents equals: 'short'
]

{ #category : 'tests' }
SpEllipsizedStringMorphTest >> testTextThatJustFitsIsShownWhole [

	| morph |
	morph := SpEllipsizedStringMorph new contents: self longText.
	morph width: (self widthOf: self longText in: morph).

	self assert: morph shownContents equals: self longText
]

{ #category : 'tests' }
SpEllipsizedStringMorphTest >> testTextTooWideShowsAsMuchAsFitsThenEllipsis [

	| morph shownSizes |
	morph := SpEllipsizedStringMorph new contents: self longText.
	"The longText was a width of more than 50, so the size 20 should add the '...'"
	shownSizes := #( 1 5 20 ).

	shownSizes do: [ :size |
		| expected |
		expected := (self longText first: size) , '...'.
		morph width: (self widthOf: expected in: morph).
		self assert: morph shownContents equals: expected ]
]

{ #category : 'tests' }
SpEllipsizedStringMorphTest >> testWithoutRoomForALetterShowsOnlyEllipsis [

	| morph tooNarrowForOneLetter |
	morph := SpEllipsizedStringMorph new contents: self longText.
	tooNarrowForOneLetter := (self widthOf: (self longText first: 1) , '...' in: morph) - 1.
	morph width: tooNarrowForOneLetter.

	self assert: morph shownContents equals: '...'
]

{ #category : 'helpers' }
SpEllipsizedStringMorphTest >> widthOf: aString in: aMorph [

	^ aMorph fontToUse widthOfString: aString
]
