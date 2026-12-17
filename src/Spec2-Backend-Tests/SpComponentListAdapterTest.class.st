Class {
	#name : 'SpComponentListAdapterTest',
	#superclass : 'SpAbstractWidgetAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpComponentListAdapterTest >> classToTest [

	^ SpComponentListPresenter 
]

{ #category : 'tests' }
SpComponentListAdapterTest >> testAddPresenterAddsWidget [

	| button |
	button := SpButtonPresenter new.
	presenter addPresenter: button.
	
	backendForTest waitUntilUIRedrawed.
	self assert: self adapter children first equals: button adapter widget 
]

{ #category : 'tests' }
SpComponentListAdapterTest >> testEmptyPresenterHasEmptyAdapter [
	
	backendForTest waitUntilUIRedrawed.
	self assertEmpty: self adapter children
]

{ #category : 'tests' }
SpComponentListAdapterTest >> testSelectIndexScrollToSelectionShowsTheSelection [

	| list listWindow table |
	list := SpComponentListPresenter new
		        presenters: ((1 to: 100) collect: [ :each | SpLabelPresenter new label: each asString; yourself ]);
		        yourself.
	listWindow := list open.
	[
	backendForTest waitUntilUIRedrawed.
	list selectIndex: 80 scrollToSelection: true.
	backendForTest waitUntilUIRedrawed.
	table := list adapter widget.
	self assert: (80 between: table firstVisibleRowIndex and: table lastVisibleRowIndex) ] ensure: [ listWindow close ]
]
