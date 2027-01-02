Class {
	#name : 'SpBoxLayoutAdapterTest',
	#superclass : 'SpLayoutAdapterTest',
	#category : 'Spec2-Backend-Tests-Layout',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Layout'
}

{ #category : 'testing' }
SpBoxLayoutAdapterTest class >> isAbstract [

	^ self == SpBoxLayoutAdapterTest
]

{ #category : 'helpers' }
SpBoxLayoutAdapterTest >> add16By16ImageTo: aLayout [

	aLayout add: (presenter newImage image: (presenter iconNamed: 'box')) withConstraints: [ :constraints | constraints height: 16; width: 16 ]
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testAdapterElementsAreInSameOrderThanLayout [

	| first second |
	layout add: (first := SpButtonPresenter new).
	layout add: (second := SpButtonPresenter new).
	self assert: self adapter children first equals: first adapter widget.
	self assert: self adapter children second equals: second adapter widget.
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testAddElementAddsToAdapter [

	layout add: SpButtonPresenter new.
	self deny: self adapter isEmpty
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testAddElementAfterOpenAddsToAdapter [

	layout add: SpButtonPresenter new.
	self openInstance.
	
	layout add: SpButtonPresenter new.
	self assert: self adapter children size equals: 2
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testAlignCenterPlacesAnElementInTheMiddle [

	| label distance |
	label := SpLabelPresenter new
		         label: 'Text';
		         yourself.
	layout
		vAlignCenter;
		hAlignCenter;
		add: label expand: false.
	self openInstance.
	backendForTest layOutWindowOf: self.

	distance := (backendForTest boundsOf: label adapter) center - (backendForTest boundsOf: self adapter) center.
	self assert: distance x abs <= 1.
	self assert: distance y abs <= 1
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testAlignEndPlacesAnElementInTheBottomRightCorner [

	| label |
	label := SpLabelPresenter new
		         label: 'Text';
		         yourself.
	layout
		vAlignEnd;
		hAlignEnd;
		add: label expand: false.
	self openInstance.
	backendForTest layOutWindowOf: self.

	self assert: (backendForTest boundsOf: label adapter) bottomRight equals: (backendForTest boundsOf: self adapter) bottomRight
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testLayoutCanHaveMoreThanTwoChildren [

	layout add: SpButtonPresenter new.
	layout add: SpButtonPresenter new.
	layout add: SpButtonPresenter new.
	
	self assert: layout children size equals: 3
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testMovingChildToAnotherContainerAndRemovingOldContainerKeepsChildSubscribed [

	| oldContainer newContainer tree |
	tree := presenter newTree
		roots: #( #a #b );
		children: [ :each | #() ];
		yourself.
	oldContainer := SpPresenter new
		layout: (SpBoxLayout newTopToBottom add: tree; yourself);
		yourself.
	newContainer := SpPresenter new
		layout: SpBoxLayout newTopToBottom;
		yourself.
	layout add: oldContainer; add: newContainer.
	self openInstance.

	tree needRebuild: false.
	newContainer layout add: tree.
	layout remove: oldContainer.

	tree selectPath: #( 2 ).
	self assert: tree adapter widget selectedIndexes equals: #( 2 ).
	tree roots: #( #x #y #z ).
	self assert: tree adapter widget dataSource numberOfRows equals: 3
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testSwitchingLayoutWithNeedRebuildFalseKeepsChildSubscribed [

	| tree secondLayout |
	tree := presenter newTree
		roots: #( #a #b );
		children: [ :each | #() ];
		yourself.
	layout add: tree.
	self openInstance.

	tree needRebuild: false.
	secondLayout := SpBoxLayout newTopToBottom add: tree; yourself.
	presenter layout: secondLayout.
	presenter build.

	tree selectPath: #( 2 ).
	self assert: tree adapter widget selectedIndexes equals: #( 2 ).
	tree roots: #( #x #y #z ).
	self assert: tree adapter widget dataSource numberOfRows equals: 3
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testTreeSelectionCallbackReceivesMultipleSelectionModeAfterSwitch [

	| tree receivedMode |
	tree := presenter newTree
		roots: #( #a #b #c );
		children: [ :each | #() ];
		yourself.
	receivedMode := nil.
	tree whenSelectionChangedDo: [ :mode | receivedMode := mode ].
	tree beMultipleSelection.
	tree selectPaths: #( #( 1 ) #( 2 ) ).

	self assert: receivedMode == tree selection.
	self assert: receivedMode isMultipleSelection.
	self assert: receivedMode selectedItems equals: #( #a #b )
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testUpdateOnOpenPresenterKeepsChildTreeSubscribed [

	| tree |
	tree := presenter newTree
		roots: #( #a #b );
		children: [ :each | #() ];
		yourself.
	layout add: tree.
	self openInstance.

	presenter update.

	tree selectPath: #( 2 ).
	self assert: tree adapter widget selectedIndexes equals: #( 2 ).
	tree roots: #( #x #y #z ).
	self assert: tree adapter widget dataSource numberOfRows equals: 3
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testRemoveAndReAddCompositeUnsubscribesOldLayoutAdapters [

	| inner label |
	inner := SpPresenter new.
	inner layout: SpBoxLayout newTopToBottom.
	layout add: inner.
	self openInstance.

	3 timesRepeat: [
		layout remove: inner.
		layout add: inner ].

	self assert: (inner layout announcer subscriptions subscriptions
		collect: #subscriber as: Set) size equals: 1.

	label := inner newLabel label: 'added once'; yourself.
	inner layout add: label.
	self assert: inner adapter children size equals: 1
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testRemoveAndReAddListUnsubscribesOldAdapters [

	| list |
	list := presenter newList items: #( 1 2 3 ); yourself.
	layout add: list.
	self openInstance.

	3 timesRepeat: [
		layout remove: list.
		layout add: list ].

	self assert: (list announcer subscriptions subscriptions
		select: [ :each | each subscriber isKindOf: SpAbstractAdapter ]) size equals: 1.
	self assert: ((list verticalAlignment observablePropertyNamed: #desiredVisibleRow) subscriptions
		collect: #receiver as: Set) size equals: 1.
	self assert: (((list selection observablePropertyNamed: #selectedIndex) subscriptions
		select: [ :each | each receiver isKindOf: SpAbstractAdapter ])
		collect: #receiver as: Set) size equals: 1
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testRemoveAndReAddTreeTableUnsubscribesOldAdapters [

	| tree |
	tree := presenter newTreeTable
		addColumn: (SpStringTableColumn evaluated: #printString);
		roots: #( 1 2 3 );
		children: [ :each | #() ];
		yourself.
	layout add: tree.
	self openInstance.

	3 timesRepeat: [
		layout remove: tree.
		layout add: tree ].

	self assert: (tree announcer subscriptions subscriptions
		select: [ :each | each subscriber isKindOf: SpAbstractAdapter ]) size equals: 1.
	self assert: ((tree verticalAlignment observablePropertyNamed: #desiredVisibleRow) subscriptions
		collect: #receiver as: Set) size equals: 1.
	self assert: ((tree selection observablePropertyNamed: #selection) subscriptions
		collect: #receiver as: Set) size equals: 1
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testRemoveElementAddedAfterOpenRemovesFromAdapter [

	| element |
	layout add: (element := SpButtonPresenter new).
	self openInstance.
	
	layout remove: element.
	self assert: self adapter isEmpty
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testRemoveElementRemovesFromAdapter [

	| element |
	layout add: (element := SpButtonPresenter new).
	layout remove: element.
	self assert: self adapter isEmpty
]

{ #category : 'tests' }
SpBoxLayoutAdapterTest >> testReplaceElementAfterOpen [
	| p1 toReplace p2 replacement |
	
	layout add: (p1 := SpLabelPresenter new).
	layout add: (toReplace := SpLabelPresenter new).
	layout add: (p2 := SpLabelPresenter new).
	self openInstance.
	
	replacement := SpButtonPresenter new.
	layout replace: toReplace with: replacement.
	
	self assert: self adapter children size equals: 3.
	self 
		assert: self adapter children 
		equals: { 
			p1 adapter widget. 
			replacement adapter widget. 
			p2 adapter widget }
]
