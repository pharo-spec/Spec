Extension { #name : 'Morph' }

{ #category : '*Spec2-Adapters-Morphic' }
Morph >> fitsHeightToContents [
	"Answer whether I set my own height from my contents (for example a label wrapping its text), so that a layout can trust my height instead of a fixed one.
	The height of other morphs can come from the cell a layout gave them: a layout using it to size this cell would never let it shrink."

	^ false
]

{ #category : '*Spec2-Adapters-Morphic' }
Morph >> presenter [

	^ self valueOfProperty: #presenter ifAbsent: [ nil ]
]

{ #category : '*Spec2-Adapters-Morphic' }
Morph >> presenter: aPresenter [

	self 
		setProperty: #presenter 
		toValue: aPresenter 
]
