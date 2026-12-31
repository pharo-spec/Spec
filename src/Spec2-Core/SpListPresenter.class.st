"
A `SpListPresenter` is presenter which handles a basic list displaying information about a domain list. 
For example a list presenter will display the name of a list of contacts. It refines the API of `SpAbstractListPresenter` that is shared with `SpComponentListPresenter` (which is a list of presenters) and `SpTablePresenter` (which is a list with multiple columns in a sense). 

### Design point
There are two design points worth notice:

A list presenter has a strategy that encapsulates specific API and action related to selection (how to select, how many items can be selected, currently selected items...). Such strategy is accessed via the `selection` message. It returns an instance of subclasses of `SpAbstractSelectionMode`: `SpMultipleSelectionMode` and `SpSingleSelectionMode`. 
It means many fonctionality related to the selection (selected items, multiple items, ....) are defined in the API of the mode and not of the main class.
 
A list presenter does not offer the possibility to add one item in isolation instead you should use the `items:` setter to set the full list domain object. The responsibility to manage the items displayed by a list presenter is not the one of that list presenter but its users e.g, the presenter you will write and that instantiates and uses the list presenter. This is normal since there is no way that the list presenter could track changes into the domain object representing the list items.
"
Class {
	#name : 'SpListPresenter',
	#superclass : 'SpAbstractListPresenter',
	#traits : 'SpTDecoratedText',
	#classTraits : 'SpTDecoratedText classTrait',
	#instVars : [
		'#allowToSelect => ObservableSlot',
		'#autoDeselect => ObservableSlot',
		'#headerTitle => ObservableSlot',
		'#display => ObservableSlot',
		'#icon => ObservableSlot'
	],
	#category : 'Spec2-Core-Widgets-Table',
	#package : 'Spec2-Core',
	#tag : 'Widgets-Table'
}

{ #category : 'specs' }
SpListPresenter class >> adapterName [

	^ #ListAdapter
]

{ #category : 'specs' }
SpListPresenter class >> windowTitle [

	^ 'List'
]

{ #category : 'private' }
SpListPresenter >> clickOnSelectedItem [
	| item |

	item := self selection selectedItem.
	^ item isNotNil 
		and: [ (item respondsTo: #click) 
		and: [ item click ] ]
]

{ #category : 'api' }
SpListPresenter >> display [
	"Answer the display block that will transform the objects from `SpAbstractListPresenter>>#model` into a
	 displayable string."

	^ display
]

{ #category : 'api' }
SpListPresenter >> display: aBlock [
	"Set the block that will be applied on each of the list items. 
	 The result of the block will be used to display the item on the screen.
	 `aBlock` receives one argument.
	 Here is the typical example:

	 initializePresenters
   		...
   		fontFamilyList := self newList.
		fontFamilyList display: [ :fontFamily | fontFamily familyName ]
   		...
	 "

	display := aBlock
]

{ #category : 'api' }
SpListPresenter >> displayAlignment: aBlock [
	"aBlock must return an instance of `SpColumnAlignment`"

	super displayAlignment: aBlock.
	self displayChanged
]

{ #category : 'private' }
SpListPresenter >> displayChanged [

	self withAdapterDo: [ :anAdapter | anAdapter refreshWidgetDisplay ]
]

{ #category : 'api' }
SpListPresenter >> displayIcon [
	"Return the block used to return an icon that will be displayed in the list"

	^ icon
]

{ #category : 'api' }
SpListPresenter >> displayIcon: aBlock [
	"Set a block which takes an item as argument and returns the icon to display in the list. 
	 `aBlock` receives one argument"

	icon := aBlock
]

{ #category : 'private' }
SpListPresenter >> displayValueAt: anIndex [
	"Return the effective string that is displayed on the list. 
	Note that it is different from the item, because often an item is an object whose only a facette (e.g., name) is displayed. In such case displayValueAt: return the string of the displayed facette"

	^ self displayValueFor: (model at: anIndex)
]

{ #category : 'private' }
SpListPresenter >> displayValueFor: anObject [

	^ self display value: anObject
]

{ #category : 'testing' }
SpListPresenter >> hasHeaderTitle [
	"Answer true if the list has a title (See `SpListPresenter>>#headerTitle:`)."

	^ headerTitle isEmptyOrNil not
]

{ #category : 'testing' }
SpListPresenter >> hasIcons [
	"Answer true if the list has an icon provider (See `SpListPresenter>>#icons:`)."

	^ self displayIcon isNotNil
]

{ #category : 'api' }
SpListPresenter >> headerTitle [
	"Answer the header title."

	^ headerTitle
]

{ #category : 'api' }
SpListPresenter >> headerTitle: aString [
	"Set the header title."

	headerTitle := aString
]

{ #category : 'api' }
SpListPresenter >> hideHeaderTitle [
	"Hide list header."

	headerTitle := nil
]

{ #category : 'private' }
SpListPresenter >> iconFor: anItem [

	^ self displayIcon
		cull: anItem
		cull: self
]

{ #category : 'initialization' }
SpListPresenter >> initialize [

	super initialize.
	self enableSearch.
	autoDeselect := true.
	allowToSelect := true.
	display := [ :object | object asStringOrText ]
]

{ #category : 'private' }
SpListPresenter >> prepareForFilteredDataSourceWith: items [
	model := items
]

{ #category : 'private' }
SpListPresenter >> registerEvents [
	super registerEvents.
	"Do not use whenAutoDeselectChangedDo: to avoid the deprecation warning."
	self 
		property: #autoDeselect 
		whenChangedDo: [ :aBoolean | self changed: #autoDeselect: with: {aBoolean} ].
	self whenDisplayChangedDo: [ self displayChanged ].
	self whenIconsChangedDo: [ self displayChanged ].
	self 
		property: #headerTitle 
		whenChangedDo: [ 
			self withAdapterDo: [ :anAdapter | anAdapter refreshWidgetHeaderTitle ] ]
]

{ #category : 'private' }
SpListPresenter >> resetListSelection [
	self selectIndex: 0
]

{ #category : 'api' }
SpListPresenter >> scrollIndex [
	"Answer a <Number> representing the receiver's element scroll index"

	^ self adapter widget showIndex.
]

{ #category : 'api' }
SpListPresenter >> scrollToIndex: anIndex [
	"Scroll the receiver to the element whose index is anIndex."

	self adapter widget scrollToIndex: anIndex
]

{ #category : 'api - selection' }
SpListPresenter >> selectionMode: aMode [
	"The new mode starts without any selected item, so what was selected is lost."

	super selectionMode: aMode.
	self withAdapterDo: [ :anAdapter | anAdapter refreshWidgetSelection ]
]

{ #category : 'api' }
SpListPresenter >> updateList [
	"Update the list re taking the list defined in `SpAbstractListPresenter>>#model` and filling the list with 
	 them (this is useful when the list contained changed internally (like adding element to a collection, etc.). 
	 Sending this message will reset any existing selection."

	self withAdapterDo: [ :anAdapter | anAdapter refreshWidgetList ].
	self unselectAll
]

{ #category : 'api - events' }
SpListPresenter >> whenDisplayChangedDo: aBlock [
	"Inform when the display block has changed.
 	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #display whenChangedDo: aBlock
]

{ #category : 'api - events' }
SpListPresenter >> whenIconsChangedDo: aBlock [
	"Inform when the icons block has changed.
 	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #icon whenChangedDo: aBlock
]
