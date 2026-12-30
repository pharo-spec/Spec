Class {
	#name : 'SpLinkPresenterTest',
	#superclass : 'SpSmokeTest',
	#category : 'Spec2-Tests-Core-Widgets',
	#package : 'Spec2-Tests',
	#tag : 'Core-Widgets'
}

{ #category : 'accessing' }
SpLinkPresenterTest >> classToTest [
	^ SpLinkPresenter
]

{ #category : 'tests' }
SpLinkPresenterTest >> testBeWrap [

	presenter beWrap.
	self assert: presenter isWrap.

	presenter beNotWrap.
	self deny: presenter isWrap
]

{ #category : 'tests' }
SpLinkPresenterTest >> testIsNotWrapByDefault [

	self deny: presenter isWrap
]

{ #category : 'tests' }
SpLinkPresenterTest >> testLabelIsUrlByDefault [
	self assert: presenter label isNil.
	presenter url: 'Test'.
	self assert: presenter label equals: 'Test'.
	presenter label: 'Label'.
	self assert: presenter label equals: 'Label'
]

{ #category : 'tests' }
SpLinkPresenterTest >> testUrl [

	self assert: presenter url isNil.
	presenter url: 'https://pharo.org'.
	self assert: presenter url equals: 'https://pharo.org'
]

{ #category : 'tests' }
SpLinkPresenterTest >> testWhenActionChangedDo [
	| count result |
	count := 0.
	presenter
		whenActionChangedDo: [ :block | 
			count := count + 1.
			result := block ].
	presenter action: [ 'Test' ].
	self assert: result isBlock.
	self assert: result value equals: 'Test'.
	self assert: count equals: 1
]

{ #category : 'tests' }
SpLinkPresenterTest >> testWhenLabelChangedDo [
	| count result |
	count := 0.
	presenter
		whenLabelChangedDo: [ :label | 
			count := count + 1.
			result := label ].
	presenter label: 'Test'.
	self assert: result equals: 'Test'.
	self assert: count equals: 1
]

{ #category : 'tests' }
SpLinkPresenterTest >> testWhenUrlChangedDo [

	| count result |
	count := 0.
	presenter whenUrlChangedDo: [ :aUrl |
		count := count + 1.
		result := aUrl ].
	presenter url: 'https://pharo.org'.
	self assert: result equals: 'https://pharo.org'.
	self assert: count equals: 1
]

{ #category : 'tests' }
SpLinkPresenterTest >> testWhenWrapChangedDo [

	| newValues |
	newValues := OrderedCollection new.
	presenter whenWrapChangedDo: [ :aBoolean | newValues add: aBoolean ].

	presenter beWrap.
	presenter beNotWrap.

	self assert: newValues asArray equals: #( true false )
]
