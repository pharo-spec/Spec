Class {
	#name : 'SpMorphicTableCellLayoutTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'helpers' }
SpMorphicTableCellLayoutTest >> cellOf: someMorphs extent: aPoint [

	| cell |
	cell := Morph new
		        layoutPolicy: SpMorphicTableCellLayout new;
		        extent: aPoint;
		        yourself.
	someMorphs do: [ :each | cell addMorphBack: each ].
	cell fullBounds.
	^ cell
]

{ #category : 'helpers' }
SpMorphicTableCellLayoutTest >> cellOf: someMorphs width: aNumber [
	"The height, 20, is not important: the tests only check the width."

	^ self cellOf: someMorphs extent: aNumber @ 20
]

{ #category : 'tests' }
SpMorphicTableCellLayoutTest >> testAMorphIsCenteredInTheHeightUnlessItFillsIt [

	| iconSide rowHeight icon filler cell |
	iconSide := 16.
	rowHeight := 3 * iconSide.
	icon := Morph new
		        extent: iconSide asPoint;
		        yourself.
	filler := Morph new
		          vResizing: #spaceFill;
		          yourself.

	cell := self
		        cellOf: {
			        icon.
			        filler }
		        extent: 2 * iconSide @ rowHeight.

	self assert: icon height equals: iconSide.
	self assert: icon top - cell top equals: cell bottom - icon bottom.
	self assert: filler top equals: cell top.
	self assert: filler height equals: rowHeight
]

{ #category : 'tests' }
SpMorphicTableCellLayoutTest >> testAMorphOfAnotherColumnThatFillsTakesTheRoomLeft [

	| name filler roomLeft |
	name := self textMorph: 'aName'.
	filler := Morph new
		          hResizing: #spaceFill;
		          yourself.
	roomLeft := name textWidth.

	self
		cellOf: {
			name.
			filler }
		width: name textWidth + filler minExtent x + roomLeft.

	self assert: name width equals: name textWidth.
	self assert: filler width equals: filler minExtent x + roomLeft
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
SpMorphicTableCellLayoutTest >> testTheCellCanGetAsNarrowAsItsMorphsThatKeepTheirWidth [

	| iconSide icon name cell |
	iconSide := 16.
	icon := Morph new
		        extent: iconSide asPoint;
		        yourself.
	name := self textMorph: 'aNameMuchWiderThanTheIcon'.
	cell := self
		        cellOf: {
			        icon.
			        name }
		        width: icon width + name textWidth.
	"Morphic asks the layout only for a cell that can change its size."
	cell
		hResizing: #spaceFill;
		vResizing: #spaceFill.

	self assert: cell minExtent equals: iconSide @ (iconSide max: name height)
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
