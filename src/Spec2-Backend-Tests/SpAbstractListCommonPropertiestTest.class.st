Class {
	#name : 'SpAbstractListCommonPropertiestTest',
	#superclass : 'SpAbstractWidgetAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'testing' }
SpAbstractListCommonPropertiestTest class >> isAbstract [
	^ self == SpAbstractListCommonPropertiestTest
]

{ #category : 'initialization' }
SpAbstractListCommonPropertiestTest >> initializeTestedInstance [ 

	presenter items: #(10 20 30).
]

{ #category : 'tests' }
SpAbstractListCommonPropertiestTest >> testChangeListInPresenterUpdatesWidget [

	self presenter items: #( '1' '2' '3').

	backendForTest assertList: self adapter displayItems: #('1' '2' '3')
]

{ #category : 'tests' }
SpAbstractListCommonPropertiestTest >> testDoubleClickActivatesRowInDoubleClickActivationMode [

	| activated |
	activated := false.
	self presenter activateOnDoubleClick.
	self presenter whenActivatedDo: [ activated := true ].
	
	backendForTest doubleClickFirstRowAndColumn: self adapter.
		
	self assert: activated
]

{ #category : 'tests - scrolling' }
SpAbstractListCommonPropertiestTest >> testFirstVisibleRowIsInitiallyFirstRow [
	presenter items: (1 to: 500).
	self openInstance.
	self assert: presenter verticalAlignment firstVisibleRowIndex equals: 1
]

{ #category : 'tests' }
SpAbstractListCommonPropertiestTest >> testRightClickShowsMenu [
	| menu |

	presenter contextMenu: (menu := SpMockMenuPresenter new).
	self deny: menu shown.
	self emulateRightClick.
	self assert: menu shown
]

{ #category : 'tests' }
SpAbstractListCommonPropertiestTest >> testRightClickShowsMenuWhenThereAreNoItems [
	| menu |

	presenter
		items: #();
		contextMenu: (menu := SpMockMenuPresenter new).

	self deny: menu shown.
	self emulateRightClick.
	self assert: menu shown
]

{ #category : 'tests' }
SpAbstractListCommonPropertiestTest >> testSingleClickActivatesRowInSingleClickActivationMode [

	| activated |
	activated := false.
	self presenter
		activateOnSingleClick;
		whenActivatedDo: [ activated := true ].

	backendForTest clickFirstRowAndColumn: self adapter.
	
	self assert: activated.
]

{ #category : 'tests' }
SpAbstractListCommonPropertiestTest >> testTypePerformsSearch [

	self presenter selection selectIndex: 1. "10"
	self adapter type: '2'. 
	self 
		assert: self presenter selection selectedIndex 
		equals: 2 "20"
]

{ #category : 'tests' }
SpAbstractListCommonPropertiestTest >> testUpdateItemsKeepingSelection [

	| isAnnounced |
	presenter selectItem: 30.
	self openInstance.
	isAnnounced := false.
	presenter whenSelectionChangedDo: [ isAnnounced := true ].

	presenter defer: [ presenter updateItemsKeepingSelection: #( 5 10 20 30 ) ].

	self assert: self adapter selectedIndexes asArray equals: #( 4 ).
	self assert: presenter selectedItem equals: 30.
	self deny: isAnnounced
]
