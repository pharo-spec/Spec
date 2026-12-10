Class {
	#name : 'SpMorphicTableCellLayoutTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'helpers' }
SpMorphicTableCellLayoutTest >> cellOf: someMorphs width: aNumber [

	| cell |
	cell := Morph new
		        layoutPolicy: SpMorphicTableCellLayout new;
		        extent: aNumber @ 20;
		        yourself.
	someMorphs do: [ :each | cell addMorphBack: each ].
	cell fullBounds.
	^ cell
]

{ #category : 'tests' }
SpMorphicTableCellLayoutTest >> testATextGetsNarrowerOnlyOnceTheNextOneHasNoRoomLeft [

	| first second roomMissing |
	first := self textMorph: 'aFirstText'.
	second := self textMorph: 'aSecondText'.
	roomMissing := second textWidth + (first textWidth // 2).

	self
		cellOf: {
			first.
			second }
		width: first textWidth + second textWidth - roomMissing.

	self assert: second width equals: 0.
	self assert: first width equals: first textWidth - (first textWidth // 2)
]

{ #category : 'tests' }
SpMorphicTableCellLayoutTest >> testAnAlignedTextTakesTheRoomLeft [

	| letter name roomLeft |
	letter := self textMorph: 'A'.
	name := (self textMorph: 'aName')
		        alignment: TextAlignment rightFlush;
		        yourself.
	roomLeft := name textWidth.

	self
		cellOf: {
			letter.
			name }
		width: letter textWidth + name textWidth + roomLeft.

	self assert: letter width equals: letter textWidth.
	self assert: name width equals: name textWidth + roomLeft
]

{ #category : 'tests' }
SpMorphicTableCellLayoutTest >> testTextsTakeTheWidthOfTheirTexts [

	| letter name roomForBothAndMore |
	letter := self textMorph: 'A'.
	name := self textMorph: 'aName'.
	roomForBothAndMore := 2 * (letter textWidth + name textWidth).

	self
		cellOf: {
			letter.
			name }
		width: roomForBothAndMore.

	self assert: letter width equals: letter textWidth.
	self assert: name width equals: name textWidth.
	self assert: name left equals: letter right
]

{ #category : 'tests' }
SpMorphicTableCellLayoutTest >> testTheLastTextGetsNarrowerFirst [

	| letter name roomMissing |
	letter := self textMorph: 'A'.
	name := self textMorph: 'aNameTooLongForItsCell'.
	roomMissing := name textWidth // 2.

	self
		cellOf: {
			letter.
			name }
		width: letter textWidth + name textWidth - roomMissing.

	self assert: letter shownContents equals: 'A'.
	self assert: name width equals: name textWidth - roomMissing.
	self assert: (name shownContents endsWith: '...')
]

{ #category : 'helpers' }
SpMorphicTableCellLayoutTest >> textMorph: aString [

	^ SpEllipsizedStringMorph new contents: aString
]
