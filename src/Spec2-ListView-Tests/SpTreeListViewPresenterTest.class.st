Class {
	#name : 'SpTreeListViewPresenterTest',
	#superclass : 'SpAbstractTreePresenterTest',
	#category : 'Spec2-ListView-Tests',
	#package : 'Spec2-ListView-Tests'
}

{ #category : 'testing' }
SpTreeListViewPresenterTest class >> shouldInheritSelectors [

	^ true
]

{ #category : 'accessing' }
SpTreeListViewPresenterTest >> classToTest [

	^ SpTreeListViewPresenter
]

{ #category : 'tests' }
SpTreeListViewPresenterTest >> testOpenWithoutRoots [

	presenter := self classToTest newApplication: self application.
	self openInstance.
	self assertEmpty: presenter roots
]

{ #category : 'tests' }
SpTreeListViewPresenterTest >> testSetRootsAfterOpeningWithoutRoots [

	presenter := self classToTest newApplication: self application.
	self openInstance.
	presenter roots: #( 1 2 ).
	"once open, the presenter asks the widget for the item"
	self assert: (presenter itemAtPath: #( 2 )) equals: 2
]
