Class {
	#name : 'SpMorphicSearchInputFieldAdapterTest',
	#superclass : 'SpBaseTest',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'accessing' }
SpMorphicSearchInputFieldAdapterTest class >> resources [

	^ { SpWorldResource }
]

{ #category : 'tests' }
SpMorphicSearchInputFieldAdapterTest >> testSearchInputFieldDoesNotCollapseInNestedHorizontalRow [

	| searchPresenter presenter window searchWidget |
	searchPresenter := SpSearchInputFieldPresenter new
		placeholder: 'Search...';
		yourself.
	presenter := SpPresenter new
		layout: (SpBoxLayout newTopToBottom
			add: (SpBoxLayout newLeftToRight
				add: searchPresenter;
				yourself)
			expand: false;
			add: SpNullPresenter new;
			yourself);
		yourself.

	window := presenter open.
	[
		searchWidget := searchPresenter adapter widget.
		self assert: searchWidget minExtent y >= 24.
		self assert: searchWidget height >= 24 ]
		ensure: [ window close ]
]
