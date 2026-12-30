Class {
	#name : 'SpNotebookAdapterTest',
	#superclass : 'SpAbstractWidgetAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpNotebookAdapterTest >> classToTest [
	^ SpNotebookPresenter
]

{ #category : 'initialization' }
SpNotebookAdapterTest >> initializeTestedInstance [
	presenter
		addPage: (SpNotebookPage title: 'Mock' icon: (self iconNamed: #changeUpdate) provider: [ SpButtonPresenter new ]);
		addPage: (SpNotebookPage title: 'Mock2' icon: (self iconNamed: #changeUpdate) provider: [ SpLabelPresenter new ])
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testAccessPage [

	| newPage |
	
	newPage := SpNotebookPage title: 'Mock3' provider: [ SpLabelPresenter new ].
	presenter addPage: newPage.
	self assert: (presenter pageNamed: 'Mock3') equals: newPage.
	presenter removeAll.
	self should: [ presenter pageNamed: 'Mock3' ] raise: NotFound.
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testAddPage [
	self assert: self adapter numberOfTabs equals: 2.
	presenter addPage: (SpNotebookPage title: 'Mock3' provider: [ SpLabelPresenter new ]).
	self assert: self adapter numberOfTabs equals: 3
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testChangeTitleUpdatesTab [

	presenter selectPageIndex: 2.
	self assert: self adapter selectedPageName equals: 'Mock2'.
	
	presenter selectedPage title: 'Changed'.
	self assert: self adapter selectedPageName equals: 'Changed'
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testClickOnPage [

	self adapter clickTab: 2.
	self assert: self adapter selectedPageName equals: 'Mock2'
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testHasPages [

	self assert: presenter hasPages.
	presenter removeAll.
	self deny: presenter hasPages.
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testRemoveAll [

	self assert: self adapter numberOfTabs equals: 2.
	presenter removeAll.
	self assert: self adapter numberOfTabs equals: 0
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testRemoveMiddlePageWhenLastIsSelected [

	presenter addPage: (SpNotebookPage title: 'Mock3' provider: [ SpLabelPresenter new ]).
	self assert: self adapter numberOfTabs equals: 3.
	presenter selectPageIndex: 3.
	self assert: self adapter selectedPageName equals: 'Mock3'.
	presenter removePageAt: 2.
	self assert: self adapter numberOfTabs equals: 2.
	self assert: self adapter selectedPageName equals: 'Mock3'
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testRemovePage [
	| page |
	presenter addPage: (page := SpNotebookPage title: 'Mock3' provider: [ SpLabelPresenter new ]).
	self assert: self adapter numberOfTabs equals: 3.
	presenter removePage: page.
	self assert: self adapter numberOfTabs equals: 2
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testRemovePageAt [

	presenter addPage: (SpNotebookPage title: 'Mock3' provider: [ SpLabelPresenter new ]).
	self assert: self adapter numberOfTabs equals: 3.
	presenter selectPageIndex: 1.
	self assert: self adapter selectedPageName equals: 'Mock'.
	presenter removePageAt: 2.
	self assert: self adapter numberOfTabs equals: 2.
	self assert: self adapter selectedPageName equals: 'Mock'
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testSelectedPage [
	presenter selectPageIndex: 2.
	self assert: self adapter selectedPageName equals: 'Mock2'
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testSelectingPageShouldAnnounceChangeEvent [

	| selectedPage previousPage |
	self assert: self adapter selectedPageName equals: 'Mock'.
	presenter whenSelectedPageChangedDo: [ :newPage :oldPage |
		selectedPage := newPage.
		previousPage := oldPage ].

	self adapter clickTab: 2.

	self assert: self adapter selectedPageName equals: 'Mock2'.
	self assert: previousPage title equals: 'Mock'.
	self assert: selectedPage title equals: 'Mock2'
]

{ #category : 'tests' }
SpNotebookAdapterTest >> testSelectingPageShouldAnnounceChangeEventWithNoInitialPages [

	| changed |
	"start with no pages"
	presenter removeAll.
	presenter whenSelectedPageChangedDo: [ changed := true ].
	"build without any pages"
	self widget.
	"add pages after build"
	self initializeTestedInstance.
	presenter selectPageIndex: 1.
	changed := false.
	"this should trigger the page change"
	self adapter clickTab: 2.
	self assert: self adapter selectedPageName equals: 'Mock2'.
	self assert: changed
]
