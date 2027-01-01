"
I represent a decorated part of a text that answers Cmd+click (or Ctrl+click), such as a link.
I am the Morphic side of a `SpTextPresenterDecorator` that got a block with `whenCommandClickedDo:`.

## Examples

```
SpTextPresenterDecorator exampleClickable
```

## Design Rationale

- I take the click myself because the text area opens its menu on Cmd+click: a mouse handler of the presenter would come after it.
- I am a morph over the text rather than a `TextAction` in it, because styling the code replaces the attributes of the text and would remove the action.
- I leave the other clicks to the text area, so the user can still place the cursor in a link.

## Usage

1. `SpMorphicBaseTextAdapter>>addTextSegmentDecoration:` creates me when the decoration is clickable, and adds me to the text widget.
2. The text area keeps me and moves me when the text before me changes.
3. `SpMorphicBaseTextAdapter>>removeAllTextSegmentDecorations` removes me, and the click with me.

## Implementation Notes

The selection of the text is a morph that Rubric puts in front of me: a Cmd+click on a selected part of my text goes to the text area, which opens its menu.
"
Class {
	#name : 'SpClickableTextSegmentMorph',
	#superclass : 'RubUnderlinedSegmentMorph',
	#instVars : [
		'commandClickBlock'
	],
	#category : 'Spec2-Adapters-Morphic-Base',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Base'
}

{ #category : 'instances' }
SpClickableTextSegmentMorph class >> instanceDefault [

	<sampleInstance>
	^ (self from: 1 to: 4)
		  commandClickBlock: [ self inform: 'Clicked' ];
		  yourself
]

{ #category : 'accessing' }
SpClickableTextSegmentMorph >> commandClickBlock: aBlock [

	commandClickBlock := aBlock
]

{ #category : 'geometry' }
SpClickableTextSegmentMorph >> containsPoint: aPoint [
	"Answer whether aPoint is on one of my characters. My superclass only looks at the outline when I have no highlight color"

	| index |
	(self bounds containsPoint: aPoint) ifFalse: [ ^ false ].
	textArea ifNil: [ ^ false ].
	index := (textArea paragraph characterBlockAtPoint: aPoint) stringIndex.
	^ index >= firstIndex and: [ index < lastIndex ]
]

{ #category : 'event handling' }
SpClickableTextSegmentMorph >> handlesMouseDown: anEvent [
	"Take only the Cmd+click (or Ctrl+click): any other click goes to the text below, to place the cursor or open its menu"

	^ anEvent commandKeyPressed or: [ anEvent controlKeyPressed ]
]

{ #category : 'initialization' }
SpClickableTextSegmentMorph >> initialize [

	super initialize.
	commandClickBlock := [ ]
]

{ #category : 'event handling' }
SpClickableTextSegmentMorph >> mouseDown: anEvent [

	commandClickBlock value
]
