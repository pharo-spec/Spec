Class {
	#name : 'SpSelectMultipleDialogTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'dialog',
		'windows'
	],
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'helpers' }
SpSelectMultipleDialogTest >> checkboxes [

	^ (self rowsOf: self table) flatCollect: [ :row | row allMorphs select: [ :each | each isKindOf: CheckboxMorph ] ]
]

{ #category : 'helpers' }
SpSelectMultipleDialogTest >> items [

	^ { 1. $a. 'two'. #three }
]

{ #category : 'helpers' }
SpSelectMultipleDialogTest >> openDialog [

	self showWindow: dialog openDialog
]

{ #category : 'helpers' }
SpSelectMultipleDialogTest >> rowsOf: aListOrTable [
	"Only a drawn table has rows"

	| widget |
	widget := aListOrTable adapter widget.
	widget imageForm.
	^ (1 to: aListOrTable items size) collect: [ :index | widget container exposedRows at: index ]
]

{ #category : 'running' }
SpSelectMultipleDialogTest >> setUp [

	super setUp.
	windows := OrderedCollection new.
	dialog := SpSelectMultipleDialog new
]

{ #category : 'helpers' }
SpSelectMultipleDialogTest >> showWindow: aWindowPresenter [
	"The screen of a headless image is too small for the rows of all the items"

	windows add: aWindowPresenter.
	aWindowPresenter
		beResizable;
		resize: 450 @ 300.
	aWindowPresenter adapter widget fullBounds
]

{ #category : 'helpers' }
SpSelectMultipleDialogTest >> table [

	^ dialog presenterAt: #table1
]

{ #category : 'running' }
SpSelectMultipleDialogTest >> tearDown [

	windows do: [ :each | each close ].
	super tearDown
]

{ #category : 'tests' }
SpSelectMultipleDialogTest >> testCheckingAnItemSelectsIt [

	dialog items: self items.
	self openDialog.
	self assertEmpty: dialog selectedItems.

	self checkboxes third toggleSelected.
	self checkboxes first toggleSelected.
	self assertCollection: dialog selectedItems hasSameElements: { 1. 'two' }.

	self checkboxes third toggleSelected.
	self assertCollection: dialog selectedItems hasSameElements: { 1 }
]

{ #category : 'tests' }
SpSelectMultipleDialogTest >> testDisplayAfterItems [

	dialog
		items: self items;
		display: [ :each | 'item ' , each asString ].
	self openDialog.

	self assert: self checkboxes size equals: self items size.
	self assert: (self textsShownBy: self table) equals: #( 'item 1' 'item a' 'item two' 'item three' )
]

{ #category : 'tests' }
SpSelectMultipleDialogTest >> testDisplayBeforeItems [

	dialog
		display: [ :each | 'item ' , each asString ];
		items: self items.
	self openDialog.

	self assert: self checkboxes size equals: self items size.
	self assert: (self textsShownBy: self table) equals: #( 'item 1' 'item a' 'item two' 'item three' )
]

{ #category : 'tests' }
SpSelectMultipleDialogTest >> testItemsAreShownWithIconsButWithoutDisplayBlock [

	dialog
		items: self items;
		displayIcon: [ dialog iconNamed: #add ].
	self openDialog.

	self assert: self checkboxes size equals: self items size.
	self assert: (self textsShownBy: self table) equals: self textsOfAPlainList.
	self assert: self table columns size equals: 3
]

{ #category : 'tests' }
SpSelectMultipleDialogTest >> testItemsAreShownWithoutDisplayBlock [

	dialog items: self items.
	self openDialog.

	self assert: self checkboxes size equals: self items size.
	self assert: (self textsShownBy: self table) equals: self textsOfAPlainList
]

{ #category : 'helpers' }
SpSelectMultipleDialogTest >> textsOfAPlainList [

	| list |
	list := SpListPresenter new
		        items: self items;
		        yourself.
	self showWindow: list open.
	^ self textsShownBy: list
]

{ #category : 'helpers' }
SpSelectMultipleDialogTest >> textsShownBy: aListOrTable [

	^ (self rowsOf: aListOrTable) collect: [ :row |
		  (row submorphs last allMorphs detect: [ :each | each isKindOf: StringMorph ]) contents ]
]
