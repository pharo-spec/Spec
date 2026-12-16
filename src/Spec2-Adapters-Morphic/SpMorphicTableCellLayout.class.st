"
I lay out a table cell that holds an ellipsized text (see `SpStringTableColumn>>#beEllipsized`), from left to right.
Each morph gets its own width, as in a `TableLayout`: an ellipsized text, the width of its whole text. When the cell is narrower than that, I take the missing room from the ellipsized texts, the last one first, as a text is cut from its end. When it is wider, the morphs that fill share what is left.
A `TableLayout` cannot do it: an ellipsized text would have to fill its cell to get any room, and two of them would share it equally, however long their texts.
"
Class {
	#name : 'SpMorphicTableCellLayout',
	#superclass : 'LayoutPolicy',
	#category : 'Spec2-Adapters-Morphic-Layout',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Layout'
}

{ #category : 'private' }
SpMorphicTableCellLayout >> boundsOf: aMorph left: aLeft width: aWidth in: aCellBounds [
	"Where aMorph goes in the cell: from aLeft, aWidth wide. A morph that fills the cell's height gets all of it; another one keeps its own height (at most the cell's) and is centered vertically."

	| height emptyHeight top |
	aMorph vResizing = #spaceFill ifTrue: [ ^ aLeft @ aCellBounds top extent: aWidth @ aCellBounds height ].
	height := aMorph minExtent y min: aCellBounds height.
	emptyHeight := aCellBounds height - height.
	top := aCellBounds top + (emptyHeight // 2).
	^ aLeft @ top extent: aWidth @ height
]

{ #category : 'private' }
SpMorphicTableCellLayout >> isEllipsized: aMorph [

	^ aMorph isKindOf: SpEllipsizedStringMorph
]

{ #category : 'layout' }
SpMorphicTableCellLayout >> layout: aMorph in: aRectangle [
	"Place the shown morphs of the cell from left to right, the cell's inset between two of them, each as wide as #widthsOf:in: says."

	| morphs inset insetsBetweenMorphs roomForMorphs widths left |
	morphs := self shownMorphsOf: aMorph.
	inset := aMorph cellInset asPoint x.
	insetsBetweenMorphs := inset * (morphs size - 1) max: 0.
	roomForMorphs := aRectangle width - insetsBetweenMorphs.
	widths := self widthsOf: morphs in: roomForMorphs.
	left := aRectangle left.
	morphs with: widths do: [ :each :width |
		each layoutInBounds: (self
			 boundsOf: each
			 left: left
			 width: width
			 in: aRectangle).
		left := left + width + inset ]
]

{ #category : 'layout' }
SpMorphicTableCellLayout >> minExtentOf: aMorph in: aRectangle [
	"The cell can get as narrow as its morphs that keep their width, and as low as its highest morph. An ellipsized text can get as narrow as nothing, so it does not count in the width."

	| morphs inset insetsBetweenMorphs minWidth minHeight |
	morphs := self shownMorphsOf: aMorph.
	morphs ifEmpty: [ ^ 0 @ 0 ].
	inset := aMorph cellInset asPoint x.
	insetsBetweenMorphs := inset * (morphs size - 1).
	minWidth := (morphs sum: [ :each |
		             (self isEllipsized: each)
			             ifTrue: [ 0 ]
			             ifFalse: [ each minExtent x ] ]) + insetsBetweenMorphs.
	minHeight := (morphs collect: [ :each | each minExtent y ]) max.
	^ minWidth @ minHeight
]

{ #category : 'private' }
SpMorphicTableCellLayout >> share: aRoomLeft among: someMorphs withWidths: someWidths [

	| fillerIndexes share |
	fillerIndexes := (1 to: someMorphs size) select: [ :index | self takesTheRoomLeft: (someMorphs at: index) ].
	fillerIndexes ifEmpty: [ ^ self ].
	share := aRoomLeft // fillerIndexes size.
	fillerIndexes do: [ :index | someWidths at: index put: (someWidths at: index) + share ]
]

{ #category : 'private' }
SpMorphicTableCellLayout >> shortenTextsOf: someMorphs withWidths: someWidths by: aRoomMissing [
	"The last ellipsized text gets narrower first: the first columns of a cell stay readable longest."

	| roomStillMissing |
	roomStillMissing := aRoomMissing.
	someMorphs size to: 1 by: -1 do: [ :index |
		(self isEllipsized: (someMorphs at: index)) ifTrue: [
			| shortenedBy |
			shortenedBy := (someWidths at: index) min: roomStillMissing.
			someWidths at: index put: (someWidths at: index) - shortenedBy.
			roomStillMissing := roomStillMissing - shortenedBy ] ]
]

{ #category : 'private' }
SpMorphicTableCellLayout >> shownMorphsOf: aMorph [

	^ aMorph submorphs select: [ :each | each visible ]
]

{ #category : 'private' }
SpMorphicTableCellLayout >> takesTheRoomLeft: aMorph [
	"A morph of another column of the cell (an aligned text, a text field) takes the room left when it is #spaceFill, as TableLayout gave it.
	An ellipsized text is always #spaceFill, only so that Morphic accepts the width I give it (see SpEllipsizedStringMorph>>#initialize): it takes the room left only when aligned right or centered, to place itself in it (see SpEllipsizedStringMorph>>#stringBounds)."

	^ (self isEllipsized: aMorph)
		  ifTrue: [ aMorph isLeftAligned not ]
		  ifFalse: [ aMorph hResizing = #spaceFill ]
]

{ #category : 'private' }
SpMorphicTableCellLayout >> widthOf: aMorph [
	"The width of aMorph before I share the room of the cell (see #widthsOf:in:): its whole text for an ellipsized text, otherwise the smallest width Morphic allows it, as TableLayout does.
	Not its current width: for a #spaceFill morph, it includes the room left that the last layout gave it."

	^ (self isEllipsized: aMorph)
		  ifTrue: [ aMorph textWidth ]
		  ifFalse: [ aMorph minExtent x ]
]

{ #category : 'private' }
SpMorphicTableCellLayout >> widthsOf: someMorphs in: aWidth [
	"Each morph starts from its own width (see #widthOf:). When they need more room than aWidth, the ellipsized texts give up the room missing. Otherwise, the morphs that take the room left share it."

	| widths widthOfAll roomMissing |
	widths := someMorphs collect: [ :each | self widthOf: each ].
	widthOfAll := widths inject: 0 into: [ :sum :each | sum + each ].
	roomMissing := widthOfAll - aWidth.
	roomMissing > 0
		ifTrue: [ self shortenTextsOf: someMorphs withWidths: widths by: roomMissing ]
		ifFalse: [ self share: roomMissing negated among: someMorphs withWidths: widths ].
	^ widths
]
