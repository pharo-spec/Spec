Class {
	#name : 'SpEasyTreeColumnViewPresenterTest',
	#superclass : 'SpAbstractTreePresenterTest',
	#category : 'Spec2-ListView-Tests',
	#package : 'Spec2-ListView-Tests'
}

{ #category : 'testing' }
SpEasyTreeColumnViewPresenterTest class >> shouldInheritSelectors [

	^ true
]

{ #category : 'accessing' }
SpEasyTreeColumnViewPresenterTest >> classToTest [

	^ SpEasyTreeColumnViewPresenter
]

{ #category : 'initialization' }
SpEasyTreeColumnViewPresenterTest >> initializeTestedInstance [

	presenter addColumn: (SpStringTableColumn title: 'Test' evaluated: #asString)
]

{ #category : 'tests' }
SpEasyTreeColumnViewPresenterTest >> testDisableActivationDuring [ 
	
	self skip
]

{ #category : 'tests' }
SpEasyTreeColumnViewPresenterTest >> testPathIndexOf [

	self skip
]

{ #category : 'tests' }
SpEasyTreeColumnViewPresenterTest >> testPathItemOf [

	self skip
]

{ #category : 'tests' }
SpEasyTreeColumnViewPresenterTest >> testWithAdapterPerformOrDefer [

	| received |
	received := OrderedCollection new.
	presenter withAdapterPerformOrDefer: [ :anAdapter | received add: anAdapter ].
	self assertEmpty: received.

	self openInstance.
	self assert: received size equals: 1.
	self assert: received first identicalTo: presenter contentView adapter.

	presenter withAdapterPerformOrDefer: [ :anAdapter | received add: anAdapter ].
	self assert: received size equals: 2.
	self assert: received second identicalTo: presenter contentView adapter
]
