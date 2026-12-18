Class {
	#name : 'SpDecoratedLabelAdapterTest',
	#superclass : 'SpAbstractDecoratedTextAdapterTest',
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'accessing' }
SpDecoratedLabelAdapterTest >> classToTest [

	^ SpLabelPresenter
]

{ #category : 'initialization' }
SpDecoratedLabelAdapterTest >> initializeTestedInstance [

	presenter label: 'Text'
]

{ #category : 'accessing' }
SpDecoratedLabelAdapterTest >> shownStyles [

	^ backendForTest stylesShownByLabel: self adapter
]
