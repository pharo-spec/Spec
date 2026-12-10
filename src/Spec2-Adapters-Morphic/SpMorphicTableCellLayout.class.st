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
SpMorphicTableCellLayout >> boundsOf: aMorph left: aNumber width: aWidth in: aRectangle [
	"Centered in the height of the cell, unless it fills it."

	| height |
	aMorph vResizing = #spaceFill ifTrue: [ ^ aNumber @ aRectangle top extent: aWidth @ aRectangle height ].
	height := aMorph minExtent y min: aRectangle height.
	^ aNumber @ (aRectangle top + (aRectangle height - height // 2)) extent: aWidth @ height
]

{ #category : 'private' }
SpMorphicTableCellLayout >> isEllipsized: aMorph [

	^ aMorph isKindOf: SpEllipsizedStringMorph
]

{ #category : 'layout' }
SpMorphicTableCellLayout >> layout: aMorph in: aRectangle [

	| morphs inset widths left |
	morphs := self shownMorphsOf: aMorph.
	inset := aMorph cellInset asPoint x.
	widths := self widthsOf: morphs in: aRectangle width - (inset * (morphs size - 1) max: 0).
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
	"An ellipsized text can get as narrow as nothing."

	| morphs inset |
	morphs := self shownMorphsOf: aMorph.
	morphs ifEmpty: [ ^ 0 @ 0 ].
	inset := aMorph cellInset asPoint x.
	^ (morphs inject: 0 into: [ :sum :each |
		   sum + ((self isEllipsized: each)
			    ifTrue: [ 0 ]
			    ifFalse: [ each minExtent x ]) ]) + (inset * (morphs size - 1))
	  @ (morphs inject: 0 into: [ :max :each | max max: each minExtent y ])
]

{ #category : 'private' }
SpMorphicTableCellLayout >> shownMorphsOf: aMorph [

	^ aMorph submorphs select: [ :each | each visible ]
]

{ #category : 'private' }
SpMorphicTableCellLayout >> takesTheRoomLeft: aMorph [
	"An ellipsized text fills its cell for Morphic, to get the width I give it. Only a text aligned right or centered takes the room left: it places itself in it (see SpEllipsizedStringMorph>>#stringBounds)."

	^ (self isEllipsized: aMorph)
		  ifTrue: [ aMorph isLeftAligned not ]
		  ifFalse: [ aMorph hResizing = #spaceFill ]
]

{ #category : 'private' }
SpMorphicTableCellLayout >> widthOf: aMorph [

	^ (self isEllipsized: aMorph)
		  ifTrue: [ aMorph textWidth ]
		  ifFalse: [ aMorph minExtent x ]
]

{ #category : 'private' }
SpMorphicTableCellLayout >> widthsOf: someMorphs in: aWidth [
	"Each morph's own width, then the room missing taken from the ellipsized texts, the last one first, or the room left shared by the morphs that take it."

	| widths missing fillers |
	widths := someMorphs collect: [ :each | self widthOf: each ].
	missing := (widths inject: 0 into: [ :sum :each | sum + each ]) - aWidth.
	missing > 0 ifTrue: [
		someMorphs size to: 1 by: -1 do: [ :index |
			| taken |
			(self isEllipsized: (someMorphs at: index)) ifTrue: [
				taken := (widths at: index) min: missing.
				widths at: index put: (widths at: index) - taken.
				missing := missing - taken ] ].
		^ widths ].
	fillers := (1 to: someMorphs size) select: [ :index | self takesTheRoomLeft: (someMorphs at: index) ].
	fillers do: [ :index | widths at: index put: (widths at: index) + (missing negated // fillers size) ].
	^ widths
]
