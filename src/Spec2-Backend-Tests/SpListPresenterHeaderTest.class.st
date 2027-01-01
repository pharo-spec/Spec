Class {
	#name : 'SpListPresenterHeaderTest',
	#superclass : 'SpBaseTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'tests' }
SpListPresenterHeaderTest >> testHeaderIsHiddenWhenNoTitleIsDefined [

	| list widget |
	list := SpListPresenter new
		        items: (1 to: 10);
		        display: #asString;
		        yourself.

	self deny: list hasHeaderTitle.
	widget := list build.
	widget extent: 300 @ 200.
	widget imageForm.
	self deny: list adapter firstRowIsHeader
]
