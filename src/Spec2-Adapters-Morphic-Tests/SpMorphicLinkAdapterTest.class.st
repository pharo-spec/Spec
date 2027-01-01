Class {
	#name : 'SpMorphicLinkAdapterTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'link',
		'window'
	],
	#category : 'Spec2-Adapters-Morphic-Tests-Base',
	#package : 'Spec2-Adapters-Morphic-Tests',
	#tag : 'Base'
}

{ #category : 'running' }
SpMorphicLinkAdapterTest >> setUp [

	super setUp.
	link := SpLinkPresenter new
		        label: 'A link';
		        yourself.
	window := link open
]

{ #category : 'running' }
SpMorphicLinkAdapterTest >> tearDown [

	window close.
	super tearDown
]

{ #category : 'tests' }
SpMorphicLinkAdapterTest >> testBeWrapKeepsTheColorOfADisabledLink [

	link enabled: false.

	link beWrap.

	self assert: link adapter widget color equals: link adapter theme disabledTextColor
]

{ #category : 'tests' }
SpMorphicLinkAdapterTest >> testBeWrapKeepsTheKeyboardFocus [

	link takeKeyboardFocus.

	link beWrap.

	self assert: link adapter widget hasKeyboardFocus
]

{ #category : 'tests' }
SpMorphicLinkAdapterTest >> testTheMouseKeepsTheColorOfADisabledLink [

	| widget |
	link enabled: false.
	widget := link adapter widget.

	widget mouseEnter: MouseMoveEvent new.
	self assert: widget color equals: link adapter theme disabledTextColor.
	link adapter clicked.
	self assert: widget color equals: link adapter theme disabledTextColor.
	widget mouseLeave: MouseMoveEvent new.
	self assert: widget color equals: link adapter theme disabledTextColor
]

{ #category : 'tests' }
SpMorphicLinkAdapterTest >> testTypingDoesNotEditAWrappingLink [

	link beWrap.
	link eventHandler whenKeyDownDo: [ :event |  ].
	link takeKeyboardFocus.

	link adapter type: 'xy'.

	self assert: link adapter label equals: 'A link'
]

{ #category : 'tests' }
SpMorphicLinkAdapterTest >> testWrappingLinkLeavesTheShortcutsToItsOwner [

	| owner runs |
	runs := 0.
	owner := SpPresenter new.
	link := owner newLink
		        label: 'A link';
		        beWrap;
		        yourself.
	owner
		layout: (SpBoxLayout newTopToBottom
			 add: link;
			 yourself);
		addShortcutWith: [ :action |
			action
				shortcutKey: $s meta;
				action: [ runs := runs + 1 ] ].
	window close.
	window := owner open.
	link takeKeyboardFocus.

	link adapter
		keyDown: $s asciiValue
		shift: false
		meta: true
		control: false
		option: false.

	self assert: runs equals: 1
]
