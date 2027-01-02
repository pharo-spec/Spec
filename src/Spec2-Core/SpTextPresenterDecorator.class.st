"
I specify segment decorations for text presenters.
Adapters must transform me to text segment compatible with the target backend.

For now, I can be composed of two styles, #highlight and #underlined.

With `whenCommandClickedDo:` I also make my text clickable: a Cmd+click (or Ctrl+click) on it runs the block, and a plain click still places the cursor. Removing me from the presenter removes the click.

```
SpTextPresenterDecorator exampleClickable
```
"
Class {
	#name : 'SpTextPresenterDecorator',
	#superclass : 'Object',
	#instVars : [
		'highlightColor',
		'underlineColor',
		'borderColor',
		'icon',
		'iconBlock',
		'title',
		'interval',
		'name',
		'underline',
		'commandClickBlock'
	],
	#category : 'Spec2-Core-Widgets-Text',
	#package : 'Spec2-Core',
	#tag : 'Widgets-Text'
}

{ #category : 'accessing' }
SpTextPresenterDecorator class >> defaultHighlightColor [
		
	^ Color orange alpha: 0.5
]

{ #category : 'accessing' }
SpTextPresenterDecorator class >> defaultUnderlineColor [

	^ Color transparent
]

{ #category : 'examples' }
SpTextPresenterDecorator class >> exampleClickable [
	"A Cmd+click (or Ctrl+click) on the underlined word shows a message; a plain click places the cursor"

	<example>
	^ SpTextPresenter new
		  text: 'Pharo is cool';
		  addTextSegmentDecoration: self instanceClickable;
		  open
]

{ #category : 'instance creation' }
SpTextPresenterDecorator class >> forHighlight [

	^ self new
		name: #highlight;
		highlightColor: self defaultHighlightColor;
		underlineColor: self defaultUnderlineColor;	
		yourself
]

{ #category : 'accessing' }
SpTextPresenterDecorator class >> highlightStyleName [

	^ #highlight
]

{ #category : 'instances' }
SpTextPresenterDecorator class >> instanceClickable [

	<sampleInstance>
	^ self new
		  underlineColor: Color blue;
		  interval: (1 to: 6);
		  title: 'Cmd+click to open';
		  whenCommandClickedDo: [ self inform: 'Clicked' ];
		  yourself
]

{ #category : 'accessing' }
SpTextPresenterDecorator class >> underlineStyleName [

	^ #nderline
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> borderColor [
	^ borderColor
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> borderColor: anObject [
	borderColor := anObject
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> commandClickBlock [

	^ commandClickBlock
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> highlightColor [
	^ highlightColor
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> highlightColor: anObject [
	highlightColor := anObject
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> icon [
	^ icon
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> icon: anObject [
	icon := anObject
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> iconBlock [
	^ iconBlock
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> iconBlock: anObject [
	iconBlock := anObject
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> interval [
	^ interval
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> interval: anInterval [

	interval := anInterval
]

{ #category : 'testing' }
SpTextPresenterDecorator >> isClickable [

	^ commandClickBlock isNotNil
]

{ #category : 'testing' }
SpTextPresenterDecorator >> isUnderline [

	^ underline ifNil: [ false ]
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> name [

	^ name
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> name: aString [

	name := aString
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> start [ 
	^interval first
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> stop [ 
	^interval last
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> title [
	^ title
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> title: anObject [
	title := anObject
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> underline: aBoolean [

	underline := aBoolean
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> underlineColor [
	^ underlineColor
]

{ #category : 'accessing' }
SpTextPresenterDecorator >> underlineColor: anObject [
	underlineColor := anObject
]

{ #category : 'events' }
SpTextPresenterDecorator >> whenCommandClickedDo: aBlock [
	"aBlock is run on a Cmd+click (or Ctrl+click) on the decorated text. A plain click still places the cursor"

	commandClickBlock := aBlock
]
