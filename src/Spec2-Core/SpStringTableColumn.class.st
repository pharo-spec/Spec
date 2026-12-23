"
A column to display strings.
A `SpStringTableColumn` cell can be edited (see `SpStringTableColumn>>#beEditable` and `SpStringTableColumn>>#onAcceptEdition:`)

The user need to set the evaluation block (by sending `SpTableColumn>>#evaluated:`) to answer an image (an instance of `Form`).

## Example
```
SpStringTableColumn 
	title: 'My string' 
	evaluated: [ :anObject | anObject printString ]
```
"
Class {
	#name : 'SpStringTableColumn',
	#superclass : 'SpTableColumn',
	#traits : 'SpTDecoratedText',
	#classTraits : 'SpTDecoratedText classTrait',
	#instVars : [
		'editable',
		'acceptAction',
		'sortable',
		'textChanged',
		'ellipsized'
	],
	#category : 'Spec2-Core-Widgets-Table',
	#package : 'Spec2-Core',
	#tag : 'Widgets-Table'
}

{ #category : 'api' }
SpStringTableColumn >> acceptAction [
	"Answer the action (set by `SpStringTablePresenter>>#onAcceptEdition:`) to execute when accepting an edition."
	
	^ acceptAction
]

{ #category : 'visiting' }
SpStringTableColumn >> acceptColumnVisitor: aBuilder [

	^ aBuilder visitStringColumn: self
]

{ #category : 'api' }
SpStringTableColumn >> alignment [
]

{ #category : 'api' }
SpStringTableColumn >> beEditable [ 
	"Set the cell as editable."

	editable := true
]

{ #category : 'api' }
SpStringTableColumn >> beEllipsized [
	"When the text of a cell does not fit, show its beginning followed by '...' instead of cutting it (this is the default).
	 It has no effect on editable cells, nor on a column that is not expandable: its width is already the one of its texts."

	ellipsized := true
]

{ #category : 'api' }
SpStringTableColumn >> beNotEditable [ 
	"Set the cell as not editable (this is the default)."

	editable := false
]

{ #category : 'api' }
SpStringTableColumn >> beNotEllipsized [
	"Cut the text of a cell when it does not fit."

	ellipsized := false
]

{ #category : 'api' }
SpStringTableColumn >> beNotSortable [

	self isSortable: false
]

{ #category : 'api' }
SpStringTableColumn >> beSortable [

	self isSortable: true
]

{ #category : 'comparing' }
SpStringTableColumn >> compareFunction: aBlock [
	"sets the sorting of this column to use the two argument aBlock for comparing (aBlock should return a boolean). 
	it is often simpler to use a boolean compare than the threeway compare required by sortFunction: "

	aBlock ifNil: [ 
		super sortFunction: nil. 
		self isSortable: false.
		^ self ].
	
	super sortFunction: [ :a :b| 
		(aBlock value: a value: b) 
			ifTrue:[ -1 ] 
			ifFalse:[ 1 ] ] 
		asSortFunction .
	self isSortable: true
]

{ #category : 'initialization' }
SpStringTableColumn >> initialize [ 

	super initialize.
	editable := false.
	ellipsized := true.
	sortable := true.
]

{ #category : 'testing' }
SpStringTableColumn >> isEditable [ 
	"Answer true if column has editable cells"
	
	^ editable
]

{ #category : 'testing' }
SpStringTableColumn >> isEllipsized [
	"Answer true if a text that does not fit in its cell ends with '...'"

	^ ellipsized
]

{ #category : 'testing' }
SpStringTableColumn >> isSortable [

	^ sortable and: [ self sortFunction isNotNil ]
]

{ #category : 'private' }
SpStringTableColumn >> isSortable: aBoolean [ 

	sortable := aBoolean
]

{ #category : 'api' }
SpStringTableColumn >> onAcceptEdition: aBlock [
	"Set the block to execute when cell edition is accepted.
	 `aBlock` receives two arguments: 
		- the element of the table (See `SpAbstractListPresenter>>#items:`)
		- the string entered while editing"

	acceptAction := aBlock
]

{ #category : 'api' }
SpStringTableColumn >> onTextChanged: aBlock [
	"Set the block to execute when cell edition is edited.
	 `aBlock` receives two arguments:
		- the element of the table (See `SpAbstractListPresenter>>#items:`)
		- the string entered while editing"

	textChanged := aBlock
]

{ #category : 'api' }
SpStringTableColumn >> sortFunction [

	^ super sortFunction ifNil: [
		self evaluation ifNotNil: [ :anEvaluation | anEvaluation ascending ] ]
]

{ #category : 'api' }
SpStringTableColumn >> sortFunction: aBlockOrSortFunction [
	"Set the THREEWAY sort function to apply to the values of this column in order to sort elements.
	 `aBlockOrSortFunction` is a block that receives two arguments to compare or an instace of 
	 `SortFunction`. "

	 aBlockOrSortFunction ifNil: [ 
		super sortFunction: nil.
		self isSortable: false.
		^ self ].
	
	super sortFunction: aBlockOrSortFunction asSortFunction.
	self isSortable: aBlockOrSortFunction isNotNil
]

{ #category : 'accessing' }
SpStringTableColumn >> textChanged [

	^ textChanged
]
