"
A base for tree presenters, it defines basic functionality common to all trees.
"
Class {
	#name : 'SpAbstractTreePresenter',
	#superclass : 'SpAbstractWidgetPresenter',
	#traits : 'SpTHaveWrappingScrollBars + SpTContextMenu + SpTSearchable + SpTAlignableColumn',
	#classTraits : 'SpTHaveWrappingScrollBars classTrait + SpTContextMenu classTrait + SpTSearchable classTrait + SpTAlignableColumn classTrait',
	#instVars : [
		'#roots => ObservableSlot',
		'#childrenBlock',
		'#activateOnSingleClick',
		'#activationBlock',
		'#activationCount',
		'#selectionMode',
		'#verticalAlignment'
	],
	#category : 'Spec2-Core-Widgets-Tree',
	#package : 'Spec2-Core',
	#tag : 'Widgets-Tree'
}

{ #category : 'testing' }
SpAbstractTreePresenter class >> isAbstract [

	^ super isAbstract or: [ self = SpAbstractTreePresenter ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> activateOnDoubleClick [
	"Configure the list to trigger activation on double click.
	 An element on a list can be 'activated', meaning it will trigger an event to execute an 
	 action on it. An activation is different than a selection (one can 'select' an element without 
	 activating it).
	 See `SpTreeTablePresenter>>#whenActivatedDo:`"
	
	activateOnSingleClick := false
]

{ #category : 'api' }
SpAbstractTreePresenter >> activateOnSingleClick [
	"Configure the list to trigger activation on single click.
	 An element on a list can be 'activated', meaning it will trigger an event to execute an 
	 action on it. An activation is different than a selection (one can 'select' an element without 
	 activating it).
	 See `SpTreeTablePresenter>>#whenActivatedDo:`"
	
	activateOnSingleClick := true
]

{ #category : 'api' }
SpAbstractTreePresenter >> activatesOnDoubleClick [
	"Answer true if activation event is triggered on double click"

	self
		deprecated: 'Use isActiveOnDoubleClick'
		transformWith: '`@receiver activatesOnDoubleClick' -> '`@receiver isActiveOnDoubleClick'.

	^ activateOnSingleClick not
]

{ #category : 'api' }
SpAbstractTreePresenter >> activatesOnSingleClick [
	"Answer true if activation event is triggered on single click"

	self
		deprecated: 'Use isActiveOnSingleClick'
		transformWith: '`@receiver activatesOnSingleClick' -> '`@receiver isActiveOnSingleClick'.

	^ activateOnSingleClick
]

{ #category : 'api' }
SpAbstractTreePresenter >> beMultipleSelection [
	"Enable multiple selection."

	self selectionMode: (SpTreeMultipleSelectionMode on: self)
]

{ #category : 'api' }
SpAbstractTreePresenter >> beSingleSelection [
	"Enable single selection (this is the default)."
	
	self selectionMode: (SpTreeSingleSelectionMode on: self)
]

{ #category : 'api' }
SpAbstractTreePresenter >> children [

	^ childrenBlock
]

{ #category : 'api' }
SpAbstractTreePresenter >> children: aBlock [
	"Set a block to answer the children of a node when it is expanded.
	 `aBlock` receives one argument, the node element to expand.
	 If there are no children to answer, `aBlock` needs to answer an empty collection."		

	childrenBlock := aBlock
]

{ #category : 'private' }
SpAbstractTreePresenter >> childrenFor: anObject [ 
	"Answer an array: a path gives the index of each child, and a collection such as a Set has no indexes."

	^ (self children value: anObject) asArray
]

{ #category : 'simulation' }
SpAbstractTreePresenter >> clickAtPath: aPath [

	self selectPaths: { aPath }.

	activateOnSingleClick ifFalse: [ ^ self ].
	self doActivateAtPath: aPath
]

{ #category : 'api' }
SpAbstractTreePresenter >> collapseAll [
	"Collapse all nodes of the tree. "

	self withAdapterPerformOrDefer: [ :anAdapter | 
		anAdapter collapseAll ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> collapsePath: aPath [
	"Collapse the tree path.
	`aPath` is the path to collapse. A path is an array of node indexes (e.g. #(1 2 3))"

	self withAdapterPerformOrDefer: [ :anAdapter |
		anAdapter collapsePath: aPath ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> collapsePaths: aCollectionOfPaths [
	"`aCollectionOfPaths` is a collection of paths, each an array of node indexes (e.g. { #(1 2 3). #(1 2 4) }).
	 This collapses the paths, refreshes the widget only once, leaves the selection unchanged, and notifies #whenExpandChangedDo: handlers a single time."

	self withAdapterPerformOrDefer: [ :anAdapter | anAdapter collapsePaths: aCollectionOfPaths ]
]

{ #category : 'private' }
SpAbstractTreePresenter >> disableActivationDuring: aBlock [

	"since in a multithread context we can call several times this function
	 I cannot just replace the activation block (as in older versions of this method).
	 Instead, I will just keep an activationCount variable that will change value 
	 while entering here... this will allow us to later suspend the activation (see 
	 #doActivateAtPath:) without changing the block at all.
	 This will fix two different cases: 
	 - I may be updating something *elsewere* that should trigger an activation.
	 - I can run the deactivation in different threads, and I will be sure they will be correctly deactivated."
	activationCount := activationCount + 1.
	aBlock ensure: [ 
		activationCount := activationCount - 1 ]
]

{ #category : 'private' }
SpAbstractTreePresenter >> disableEventsDuring: aBlock [
	
	self disableActivationDuring: [ 
		self disableSelectionDuring: [ 
			aBlock value ] ]
]

{ #category : 'private' }
SpAbstractTreePresenter >> disableSelectionDuring: aBlock [
	"The selection is not announced during aBlock, so I give it to the widget at the end."

	self selection disableChangedDuring: aBlock.
	self withAdapterDo: [ :anAdapter | anAdapter refreshWidgetSelection ]
]

{ #category : 'private' }
SpAbstractTreePresenter >> doActivateAtPath: aPath [
	"Activate only if there is an item at that position"
	
	(activationBlock isNil or: [ activationCount > 0 ]) ifTrue: [ ^ self ].
	self itemAtPath: aPath ifAbsent: [ ^ self ].
	activationBlock cull: ((SpTreeSingleSelectionMode on: self)
		selectPath: aPath;
		yourself)
]

{ #category : 'private' }
SpAbstractTreePresenter >> doActivateSelected [
	"Activate only if there is an item at that position"
	| selectedPath |

	(activationBlock isNil or: [ activationCount > 0 ]) ifTrue: [ ^ self ].
	selectedPath := self selection selectedPath.
	selectedPath ifNil:  [ ^ self ].
	activationBlock cull: ((SpTreeSingleSelectionMode on: self)
		selectPath: selectedPath;
		yourself)
]

{ #category : 'simulation' }
SpAbstractTreePresenter >> doubleClickAtPath: aPath [

	self selectPath: aPath.
	activateOnSingleClick ifTrue: [ ^ self ].
	self doActivateAtPath: aPath
]

{ #category : 'api' }
SpAbstractTreePresenter >> expandAll [
	"Expand all nodes of the tree. 
	 WARNING: If your tree is big, this operation can be slow."

	self withAdapterPerformOrDefer: [ :anAdapter | 
		anAdapter expandAll ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> expandItem: anItem [
	"Expand the item at the tree path.
	`anItem` is the item to expand (we assume it will have children, if it is 
	 not the case, no expansion will happen"

	(self selection pathOf: anItem)
		ifNotEmpty: [ :aPath | self expandPath: aPath ] 
]

{ #category : 'api' }
SpAbstractTreePresenter >> expandPath: aPath [
	"Expand the tree path.
	`aPath` is the path to expand. A path is an array of node indexes (e.g. #(1 2 3))"

	self withAdapterPerformOrDefer: [ :anAdapter |
		anAdapter expandPath: aPath ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> expandPaths: aCollectionOfPaths [
	"`aCollectionOfPaths` is a collection of paths, each an array of node indexes (e.g. { #(1 2 3). #(1 2 4) }).
	 This expands the paths, refreshes the widget only once, leaves the selection unchanged, and notifies #whenExpandChangedDo: handlers a single time."

	self withAdapterPerformOrDefer: [ :anAdapter | anAdapter expandPaths: aCollectionOfPaths ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> expandRoots [
	"Expand all roots of the tree"

	self withAdapterPerformOrDefer: [ :anAdapter | 
		anAdapter expandRoots ]
]

{ #category : 'initialization' }
SpAbstractTreePresenter >> initialize [
	
	super initialize.
	self initializeTSearchable.
	self initializeTHaveWrappingScrollBars.
	
	verticalAlignment := SpVerticalAlignment new.
	activationCount := 0.
	activationBlock := [].

	self withScrollBars.
	self registerActions.
	self registerEvents
]

{ #category : 'testing' }
SpAbstractTreePresenter >> isActiveOnDoubleClick [
	"Answer true if activation event is triggered on double click"

	^ activateOnSingleClick not
]

{ #category : 'testing' }
SpAbstractTreePresenter >> isActiveOnSingleClick [
	"Answer true if activation event is triggered on single click"

	^ activateOnSingleClick
]

{ #category : 'testing' }
SpAbstractTreePresenter >> isExpanded: aPath [ 

	self withAdapterDo: [ :anAdapter |  
		^ anAdapter isExpanded: aPath ].

	^ false
]

{ #category : 'private' }
SpAbstractTreePresenter >> itemAt: index of: anArray then: path [
	"dives into elements of tree to find the one that corresponds to path"
	| element |
	
	element := anArray at: index.
	^ path 
		ifNotEmpty: [ 
			self 
				itemAt: path first 
				of: (self childrenFor: element) 
				then: path allButFirst ]
		ifEmpty: [ 
			element ]
]

{ #category : 'private' }
SpAbstractTreePresenter >> itemAtPath: anArray [
	
	self withAdapterDo: [ :anAdapter | 
		^ anAdapter itemAtPath: anArray ].

	^ self 
		itemAt: anArray first
		of: self roots
		then: anArray allButFirst
]

{ #category : 'private' }
SpAbstractTreePresenter >> itemAtPath: anArray ifAbsent: aBlock [
	^ [ self itemAtPath: anArray ]
		on: SubscriptOutOfBounds
		do: [ aBlock value ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> items: aCollection [
	"Set the roots of a tree. This is a convenience method, synonym of `SpTreePresenter>>#roots:`"
	self unselectAll.
	self roots: aCollection
]

{ #category : 'private' }
SpAbstractTreePresenter >> pathIndexOf: anArrayOfElements [

	^ self 
		pathIndexOf: anArrayOfElements 
		in: self roots
]

{ #category : 'private' }
SpAbstractTreePresenter >> pathIndexOf: pathArray in: aCollection [ 
	| pathElement |
	
	pathElement := { aCollection indexOf: pathArray first }.
	pathArray size = 1 ifTrue: [ ^ pathElement ].
	
	^ pathElement, (self 
		pathIndexOf: pathArray allButFirst
		in: (self childrenFor: pathArray first))

]

{ #category : 'private' }
SpAbstractTreePresenter >> pathItemOf: aPath [
	"answer an array of items following a path. 
	 e.g. #(1 2 3) = { item1. item2. item3 }"

	^ self 
		pathItemOf: aPath 
		in: self roots
]

{ #category : 'private' }
SpAbstractTreePresenter >> pathItemOf: pathArray in: aCollection [ 
	| pathElement |
	
	pathElement := aCollection at: pathArray first.
	pathArray size = 1 ifTrue: [ ^ { pathElement } ].
	
	^ { pathElement }, (self 
		pathItemOf: pathArray allButFirst
		in: (self childrenFor: pathElement))

]

{ #category : 'api' }
SpAbstractTreePresenter >> refresh [
	"Forces a refresh of the tree. 
	 This is useful when some model contents has changed, but we do not want to reset the whole list 
	 (and losing selections with it)"

	self withAdapterDo: [ :anAdapter | anAdapter refreshTree ]
]

{ #category : 'initialization' }
SpAbstractTreePresenter >> registerActions [

	self ensureInternalActions
		addShortcutWith: [ :action | action
			name: 'show-context-menu';
			shortcutKey: $t actionModifier;
			action: [ self showContextMenu ] ]
]

{ #category : 'initialization' }
SpAbstractTreePresenter >> registerEvents [

	self whenMenuChangedDo: [ 
		self withAdapterDo: [ :anAdapter | anAdapter updateMenu ] ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> roots [
	"Answer the roots of the tree"

	^ roots
]

{ #category : 'api' }
SpAbstractTreePresenter >> roots: aCollection [
	"Set the roots of the tree table.
	 This is the starting point from where the whole tree will be shown."

	roots := aCollection.
	self selection clearSelection
]

{ #category : 'private' }
SpAbstractTreePresenter >> searchValueOf: item [ 

	^ item asString
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectAll [ 

	self selection selectAll
]

{ #category : 'private' }
SpAbstractTreePresenter >> selectFirst: aString [ 
	
	self isSearchEnabled ifFalse: [ ^ self ].
	self traverseTreeDo: [ :anItem :aPath |
		(self performSearch: anItem matching: aString)
			ifTrue: [ 
				self selectPath: aPath.
				^ self ] ]
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectItem: anItem [
	"Select `anItem` if it is included in model list.
	 It does not scrolls to selected element."

	self selection selectItem: anItem
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectItems: aListOfItem [
	"Select items included in `aCollection` if they are included in model list.
	 NOTE: In single selection mode it will select the first element of `aCollection` 
	 It does not scrolls to selected element."

	self selection selectItems: aListOfItem
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectPath: aPath [
	"Selects element in `aPath`
	`aPath` is the path to select. A path is an array of node indexes (e.g. #(1 2 3)).
	 It does not scrolls to selected element."

	self selection selectPath: aPath
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectPath: aPath scrollToSelection: shouldScrollToSelection [
	"Selects element in `aPath`
	`aPath` is the path to select. A path is an array of node indexes (e.g. #(1 2 3)).
	 If `shouldScrollToSelection` is true, it will scroll to selected element.
	 IMPORTANT: Scrolling to selection just has sense when the widget is already shown, because before it 
	 is displayed it does not has real bounds. In morphic (and gtk) it has a minimal extent assigned, 
	 but that will change as soon as the widget is inserted in a container and the container applies its 
	 layout."

	self withAdapterPerformOrDefer: [ :anAdapter |
		self selectPath: aPath.
		shouldScrollToSelection ifTrue: [ adapter scrollToSelection ] ]
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectPathByItems: pathArray [

	self selectPathByItems: pathArray scrollToSelection: false
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectPathByItems: pathArray scrollToSelection: aBoolean [
	"IMPORTANT: Scrolling to selection just has sense when the widget is already shown, because before it 
	 is displayed it does not has real bounds. In morphic (and gtk) it has a minimal extent assigned, 
	 but that will change as soon as the widget is inserted in a container and the container applies its 
	 layout."
	| pathIndexes |

	pathIndexes := self pathIndexOf: pathArray.
	pathIndexes size > 1 ifTrue: [ 
		self expandPath: pathIndexes allButLast ].
	self 
		selectPath: pathIndexes
		scrollToSelection: aBoolean
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectPaths: pathArray [
	"Selects all elements in `pathsArray``
	`pathsArray` is an array of paths. A path is an array of node indexes (e.g. #(1 2 3))"

	self selection selectPaths: pathArray
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectedItem [
	"Return selected item."
	
	^ self selection selectedItem
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selectedItems [
	"Return all the selected items. In single selection, it has at most one element."

	^ self selection selectedItems
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> selection [
	"Answer the selection object (an instance of `SpSingleSelectionMode` or `SpMultipleSelectionMode`).
	 This is not the item selected, but the selection container (it may contain one or many selected 
	 items)"
	
	^ selectionMode value
]

{ #category : 'api' }
SpAbstractTreePresenter >> selectionMode [
	"Answer the selection object (an instance of `SpSingleSelectionMode` or `SpMultipleSelectionMode`).
	 This is not the item selected, but the selection container (it may contain one or many selected 
	 items).
	 This is the same as `SpAbstractListPresenter>>#selection`"

	^ selectionMode
]

{ #category : 'private' }
SpAbstractTreePresenter >> selectionMode: aMode [
	
	selectionMode ifNotNil: [ 
		selectionMode transferSubscriptionsTo: aMode ].
	selectionMode := aMode
]

{ #category : 'private' }
SpAbstractTreePresenter >> traverseTree: aCollection path: aPath do: aBlock [

	aCollection withIndexDo: [ :anItem :index |
		| itemPath |
		itemPath := aPath copyWith: index.
		aBlock value: anItem value: itemPath.
		self 
			traverseTree: (self childrenFor: anItem) 
			path: itemPath 
			do: aBlock ]
]

{ #category : 'private' }
SpAbstractTreePresenter >> traverseTreeDo: aBlock [

	self 
		traverseTree: self roots 
		path: #() 
		do: aBlock
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> unselectAll [ 
	"Remove all selections"

	self selection unselectAll
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> unselectItem: anItem [
	"Remove selection of element `anItem`"

	self selection unselectItem: anItem
]

{ #category : 'api - selection' }
SpAbstractTreePresenter >> unselectPath: aPath [
	"Unselects element in `aPath`
	`aPath` is the path to select. A path is an array of node indexes (e.g. #(1 2 3))"

	self selection unselectPath: aPath
]

{ #category : 'releasing' }
SpAbstractTreePresenter >> unsubscribe: anObject [

	super unsubscribe: anObject.
	selectionMode ifNotNil: [ selectionMode unsubscribe: anObject ].
	verticalAlignment ifNotNil: [ verticalAlignment unsubscribe: anObject ]
]

{ #category : 'api' }
SpAbstractTreePresenter >> updateRootsKeepingSelection: aCollection [ 
	"Update tree roots keeping current selection. 
	 WARNING: aCollection must includes the elements selected."

	self disableActivationDuring: [ 
		self disableSelectionDuring: [
			| selectedPaths |
			
			selectedPaths := (self selection selectedPaths collect: [ :each | self pathItemOf: each ]).
			self roots: aCollection.
			selectedPaths ifNotEmpty: [
				self selectPaths: (selectedPaths collect: [ :each | self pathIndexOf: each ]) ] ] ]
]

{ #category : 'private' }
SpAbstractTreePresenter >> verticalAlignment [
	^ verticalAlignment
]

{ #category : 'api - events' }
SpAbstractTreePresenter >> whenActivatedDo: aBlock [
	"Inform when an element has been 'activated'. 
	 `aBlock` receives one argument (a selection object, see `SpAbstractSelectionMode`)"
 
 	activationCount := 0.
	activationBlock := aBlock
]

{ #category : 'api - events' }
SpAbstractTreePresenter >> whenExpandChangedDo: aBlock [
	"Inform when a tree node has been expanded or collapsed.
	 `aBlock` receives one optional argument (an instance of `SpTreeExpansionChanged`)."

	self announcer 
		when: SpTreeExpansionChanged 
		do: aBlock 
		for: aBlock receiver
]

{ #category : 'api - events' }
SpAbstractTreePresenter >> whenMultiSelectionChangedDo: aBlockClosure [ 
	"Inform when selection mode has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"
	
	selectionMode whenChangedDo: aBlockClosure 
]

{ #category : 'api - events' }
SpAbstractTreePresenter >> whenRootsChangedDo: aBlockClosure [ 
	"Inform when roots have changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #roots whenChangedDo: aBlockClosure
]

{ #category : 'api - events' }
SpAbstractTreePresenter >> whenSelectedIndexChangedDo: aBlock [ 
	"Inform when selected index has changed. 
	 `aBlock` receives one optional argument (the new element)."
	
	self whenSelectionChangedDo: [ :selection | 
		aBlock cull: selection first ]
]

{ #category : 'api - events' }
SpAbstractTreePresenter >> whenSelectedItemChangedDo: aBlock [
	"Inform when selected index has changed. 
	 `aBlock` receives one optional argument (the new element)."
	
	self whenSelectionChangedDo: [ :selection | 
		aBlock cull: (selection ifNotNil: [ selection selectedItem ]) ]
]

{ #category : 'api - events' }
SpAbstractTreePresenter >> whenSelectionChangedDo: aBlock [ 
	"Inform when selection has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"
	
	self selection whenChangedDo: (SpSelectionSubscription block: aBlock argumentBlock: [ selectionMode ])
]

{ #category : 'api - events' }
SpAbstractTreePresenter >> whenShowColumnHeadersChangedDo: aBlock [ 
	"Inform when showColumnHeaders property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"
	
	self property: #showColumnHeaders whenChangedDo: aBlock 
]
