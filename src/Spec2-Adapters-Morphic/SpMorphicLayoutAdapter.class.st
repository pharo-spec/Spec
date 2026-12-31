"
I'm a base adapter for layouts.
"
Class {
	#name : 'SpMorphicLayoutAdapter',
	#superclass : 'SpAbstractMorphicAdapter',
	#instVars : [
		'layout'
	],
	#category : 'Spec2-Adapters-Morphic-Layout',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Layout'
}

{ #category : 'accessing' }
SpMorphicLayoutAdapter >> adapter [
	
	^ nil
]

{ #category : 'accessing' }
SpMorphicLayoutAdapter >> add: aPresenter constraints: constraints [
 
	aPresenter owner: self model. 
	self widgetDo: [ :aPanel |
		self 
			basicAdd: aPresenter
			constraints: constraints 
			to: aPanel ]
]

{ #category : 'initialization' }
SpMorphicLayoutAdapter >> addActionsTo: aMorph forLayout: aLayout [
	"Make the actions declared on my presenter available from the morph of its layout.
	 Their shortcuts are installed on aMorph: Morphic dispatches keystrokes through the owner chain, so they work when any child has the focus.
	 A right click on aMorph opens a context menu with the actions visible in menus.
	 Only the root layout of the presenter does it, not its nested layouts."

	aMorph ifNil: [ ^ self ].
	self presenter layout == aLayout ifFalse: [ ^ self ].
	self presenter actions ifNil: [ ^ self ].

	self addKeyBindingsFromGroup: self presenter actions.
	aMorph on: #mouseDown send: #mouseDownForActions: to: self
]

{ #category : 'private' }
SpMorphicLayoutAdapter >> addConstraints: constraints toChild: childMorph [

	self subclassResponsibility
]

{ #category : 'initialization' }
SpMorphicLayoutAdapter >> addKeyBindingsTo: aMorph [
	"This is called before the layout actually exists. 
	 Skipping it."
]

{ #category : 'private' }
SpMorphicLayoutAdapter >> applyChildrenAlignmentTo: childMorph constraints: constraints [
	"When it applies (like the case of SpGridLayout), widgets may want to configure alignment 
	 here."
	
	^ childMorph
]

{ #category : 'styling' }
SpMorphicLayoutAdapter >> applyStyle: aPresenter to: aMorph [
	self flag: #TODO. "This is a HACK, to apply styles just when I'm using new layouts 
	(otherwise, it interferes on how the old layout is displayed). 
	 Of course, this needs to be applied where it belongs, but for now we need to keep 
	 it this way :("
	
	aPresenter adapter ifNil: [ ^ self ].
	aPresenter adapter applyStyle: aMorph
]

{ #category : 'private' }
SpMorphicLayoutAdapter >> basicAdd: aPresenter constraints: constraints to: aPanel [ 

	self subclassResponsibility
]

{ #category : 'building' }
SpMorphicLayoutAdapter >> build [
	
	^ self widget
]

{ #category : 'private' }
SpMorphicLayoutAdapter >> buildMorph: aPresenter constraints: constraints [

	| childMorph |
	childMorph := aPresenter buildWithSelector: constraints spec.
	aPresenter adapter ifNotNil: [ :anAdapter | anAdapter applyStyle ].

	"Add children alignment constraints (if applies)"
	childMorph := self
		              applyChildrenAlignmentTo: childMorph
		              constraints: constraints.
	childMorph := self addConstraints: constraints toChild: childMorph.

	^ childMorph
]

{ #category : 'building' }
SpMorphicLayoutAdapter >> buildWidget [

	^ nil
]

{ #category : 'building' }
SpMorphicLayoutAdapter >> buildWithLayout: aSpecLayout [

	^ self build
]

{ #category : 'building' }
SpMorphicLayoutAdapter >> buildWithSelector: aSelector [

	^ self build
]

{ #category : 'accessing' }
SpMorphicLayoutAdapter >> children [

	^ self subclassResponsibility
]

{ #category : 'private - actions' }
SpMorphicLayoutAdapter >> hasMenuVisibleActions [
	"Answer whether my presenter declares actions to show in a context menu (shortcut only actions are not)"

	^ self presenter actions isNotNil and: [ self presenter actions allCommands anySatisfy: [ :each | each isVisible ] ]
]

{ #category : 'testing' }
SpMorphicLayoutAdapter >> isEmpty [

	^ self children isEmpty
]

{ #category : 'testing' }
SpMorphicLayoutAdapter >> isSpLayout [

	^ true
]

{ #category : 'accessing' }
SpMorphicLayoutAdapter >> layout [

	^ layout
]

{ #category : 'factory' }
SpMorphicLayoutAdapter >> layout: aLayout [
	"Basic apply visibility to the widget.
	This call is here because layouts and widgets work differently"

	self widget presenter: self presenter.
	self applyVisibility.
	self applyStyle.
	self addKeyBindingsTo: self widget.
	self addActionsTo: self widget forLayout: aLayout.
	self addEventsTo: self widget
]

{ #category : 'private - actions' }
SpMorphicLayoutAdapter >> mouseDownForActions: anEvent [
	"Open the context menu of my presenter actions on a right click. Answer whether anEvent was handled."

	anEvent yellowButtonPressed ifFalse: [ ^ false ].
	self hasMenuVisibleActions ifFalse: [ ^ false ].
	self showActionsMenu.
	^ true
]

{ #category : 'factory' }
SpMorphicLayoutAdapter >> newPanel [

	^ self newPanelWith: TableLayout new
]

{ #category : 'factory' }
SpMorphicLayoutAdapter >> newPanelWith: aLayout [ 

	^ Morph new
		layoutPolicy: aLayout;
		hResizing: #spaceFill;
		vResizing: #spaceFill;
		color: Color transparent;
		borderColor: Color transparent;
		clipSubmorphs: true;
		"stop being grabbed"beSticky;
		borderWidth: 0;
		extent: 0 @ 0;
		yourself
]

{ #category : 'initialization' }
SpMorphicLayoutAdapter >> replaceLayoutWith: aLayout [ 

	| oldAdapter |
	self widget owner ifNil: [ ^ self ].

	oldAdapter := self.
	self model adapter: (aLayout
		buildAdapterFor: self model
		bindings: self model application adapterBindings).
		
	oldAdapter widget owner 
		replaceSubmorph: oldAdapter widget  
		by: self model adapter widget
]

{ #category : 'private - actions' }
SpMorphicLayoutAdapter >> showActionsMenu [
	"Open a context menu holding the actions of my presenter"

	self presenter newMenu
		fillWith: self presenter actions;
		openWithSpecAtPointer
]

{ #category : 'protocol' }
SpMorphicLayoutAdapter >> takeKeyboardFocus [

	self presenter presentersInFocusOrder 
		ifNotEmpty: [ :presenters | presenters first takeKeyboardFocus ]
]

{ #category : 'releasing' }
SpMorphicLayoutAdapter >> unsubscribe [

	unsubscribed == true ifTrue: [ ^ self ].
	super unsubscribe.
	layout ifNotNil: [
		layout announcer unsubscribe: self.
		layout adapter == self ifTrue: [
			layout children do: [ :each |
				| child |
				child := each isSymbol
					ifTrue: [ layout subpresenterOrLayoutNamed: each of: self presenter ]
					ifFalse: [ each ].
				(child respondsTo: #withAdapterDo:) ifTrue: [
					child withAdapterDo: [ :childAdapter |
						(childAdapter widget notNil and: [ childAdapter widget hasOwner: self widget ])
							ifTrue: [ childAdapter unsubscribe ] ] ] ] ] ]
]

{ #category : 'updating' }
SpMorphicLayoutAdapter >> updateBorderWidth [

	widget borderWidth: layout borderWidth
]
