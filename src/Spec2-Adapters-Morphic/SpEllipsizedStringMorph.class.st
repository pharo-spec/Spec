"
I show the text of a table cell whose column is ellipsized (see `SpStringTableColumn>>#beEllipsized`).
I am as wide as my text when my cell has the room, and narrower when it has not (see `SpMorphicTableCellLayout`): then I draw the beginning of my text followed by ""..."". My contents stay the whole text.
When my column is aligned, I fill the room my cell leaves me and place my text in it myself.
"
Class {
	#name : 'SpEllipsizedStringMorph',
	#superclass : 'StringMorph',
	#traits : 'SpTEllipsizedString',
	#classTraits : 'SpTEllipsizedString classTrait',
	#instVars : [
		'alignment'
	],
	#category : 'Spec2-Adapters-Morphic-Support',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Support'
}

{ #category : 'accessing' }
SpEllipsizedStringMorph >> alignment: aTextAlignment [

	alignment := aTextAlignment.
	self changed
]

{ #category : 'private' }
SpEllipsizedStringMorph >> emphasis [

	^ emphasis
]

{ #category : 'initialization' }
SpEllipsizedStringMorph >> initialize [

	super initialize.
	alignment := TextAlignment leftFlush.
	self hResizing: #spaceFill
]

{ #category : 'testing' }
SpEllipsizedStringMorph >> isLeftAligned [

	^ alignment = TextAlignment leftFlush
]

{ #category : 'geometry' }
SpEllipsizedStringMorph >> stringBounds [
	"I can be wider than my text: aligned right or centered, my text starts after some of the empty room.
	There is no empty room when not even '...' fits: the text starts at my left, as when left-aligned."

	| textWidth emptyRoom halfTheEmptyRoom |
	textWidth := self fontToUse widthOfString: self shownContents.
	emptyRoom := self width - textWidth max: 0.
	halfTheEmptyRoom := emptyRoom // 2.
	alignment = TextAlignment rightFlush ifTrue: [ ^ self bounds withLeft: self left + emptyRoom ].
	alignment = TextAlignment centered ifTrue: [ ^ self bounds withLeft: self left + halfTheEmptyRoom ].
	^ self bounds
]
