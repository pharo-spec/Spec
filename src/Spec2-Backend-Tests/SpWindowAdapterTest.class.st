Class {
	#name : 'SpWindowAdapterTest',
	#superclass : 'SpAbstractAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpWindowAdapterTest >> classToTest [

	^ SpLabelPresenter
]

{ #category : 'helpers' }
SpWindowAdapterTest >> openWindow [

	self openInstance.
	^ window
]

{ #category : 'tests' }
SpWindowAdapterTest >> testCloseWindow [

	| openedWindow |
	openedWindow := self openWindow.
	self assert: openedWindow isDisplayed.

	openedWindow close.
	backendForTest waitUntilUIRedrawed.

	self deny: openedWindow isDisplayed
]

{ #category : 'tests' }
SpWindowAdapterTest >> testMoveTo [

	| openedWindow |
	openedWindow := self openWindow.

	openedWindow moveTo: 130 @ 140.
	backendForTest waitUntilUIRedrawed.

	self assert: (backendForTest boundsOf: openedWindow adapter) origin equals: 130 @ 140
]

{ #category : 'tests' }
SpWindowAdapterTest >> testRebuildWithSpecLayout [

	| openedWindow after |
	openedWindow := self openWindow.
	after := openedWindow presenter newButton.

	openedWindow rebuildWithSpecLayout: (SpBoxLayout newTopToBottom
			 add: after;
			 yourself).
	backendForTest layOutWindowOf: self.

	self assert: ((backendForTest boundsOf: openedWindow adapter) containsRect: (backendForTest boundsOf: after adapter))
]

{ #category : 'tests' }
SpWindowAdapterTest >> testResize [

	| openedWindow |
	openedWindow := self openWindow.

	openedWindow resize: 320 @ 240.
	backendForTest waitUntilUIRedrawed.

	self assert: openedWindow size equals: 320 @ 240
]
