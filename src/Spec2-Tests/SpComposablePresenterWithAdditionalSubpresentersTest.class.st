Class {
	#name : 'SpComposablePresenterWithAdditionalSubpresentersTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'application'
	],
	#category : 'Spec2-Tests-Core',
	#package : 'Spec2-Tests',
	#tag : 'Core'
}

{ #category : 'running' }
SpComposablePresenterWithAdditionalSubpresentersTest >> setUp [
	super setUp.
	application := SpMockApplication new
]

{ #category : 'tests' }
SpComposablePresenterWithAdditionalSubpresentersTest >> testOpening [

	| aPresenter |
	aPresenter := application instantiate: SpTestingPresenterWithAdditionalPresenters.
	aPresenter open.
	#( subpresenter1 subpresenter2 subpresenter3 ) do: [ :aKey |
		self assert: (aPresenter additionalSubpresentersMap at: aKey) owner equals: aPresenter ]
]
