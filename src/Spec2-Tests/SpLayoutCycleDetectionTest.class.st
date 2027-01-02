Class {
	#name : 'SpLayoutCycleDetectionTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests-Layout',
	#package : 'Spec2-Tests',
	#tag : 'Layout'
}

{ #category : 'private' }
SpLayoutCycleDetectionTest >> newMorphicApplication [

	^ SpApplication new
		useBackend: #Morphic;
		yourself
]

{ #category : 'private' }
SpLayoutCycleDetectionTest >> newStubApplication [

	^ SpApplication new
		useBackend: #Mock;
		yourself
]

{ #category : 'tests' }
SpLayoutCycleDetectionTest >> testAddingCycleAfterOpenSignalsError [

	| app parent child window |
	app := self newMorphicApplication.
	parent := SpPresenter newApplication: app.
	child := SpPresenter newApplication: app.
	child layout: SpBoxLayout newTopToBottom.
	parent layout: (SpBoxLayout newTopToBottom
		add: child;
		yourself).
	window := parent open.
	[
		self
			should: [
				child layout: (SpBoxLayout newTopToBottom
					add: parent;
					yourself) ]
			raise: SpLayoutCycleError.
		self
			should: [ parent layout add: parent ]
			raise: SpLayoutCycleError.
		self assert: parent application equals: app.
		self assert: child owner equals: parent ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpLayoutCycleDetectionTest >> testBuildSucceedsAfterPresenterCycleError [

	| app presenter |
	app := self newMorphicApplication.
	presenter := SpPresenter newApplication: app.
	presenter layout: (SpBoxLayout newTopToBottom
		add: presenter;
		yourself).

	self should: [ presenter build ] raise: SpLayoutCycleError.
	self deny: presenter owner == presenter.

	presenter layout: (SpBoxLayout newTopToBottom
		add: (SpLabelPresenter newApplication: app);
		yourself).
	self shouldnt: [ presenter build ] raise: Error
]

{ #category : 'tests' }
SpLayoutCycleDetectionTest >> testBuildSucceedsAfterCycleError [

	| app presenter cyclicLayout validLayout |
	app := self newStubApplication.
	cyclicLayout := SpBoxLayout newTopToBottom.
	cyclicLayout add: cyclicLayout.
	presenter := SpPresenter newApplication: app.
	presenter layout: cyclicLayout.

	self should: [ presenter build ] raise: SpLayoutCycleError.

	validLayout := SpBoxLayout newTopToBottom
		add: (SpLabelPresenter newApplication: app);
		yourself.
	presenter layout: validLayout.
	self shouldnt: [ presenter build ] raise: Error
]

{ #category : 'tests' }
SpLayoutCycleDetectionTest >> testDirectLayoutCycleSignalsError [

	| app presenter layout |
	app := self newStubApplication.
	layout := SpBoxLayout newTopToBottom.
	layout add: layout.
	presenter := SpPresenter newApplication: app.
	presenter layout: layout.

	self should: [ presenter build ] raise: SpLayoutCycleError
]

{ #category : 'tests' }
SpLayoutCycleDetectionTest >> testDirectPresenterCycleSignalsError [

	| app presenter |
	app := self newStubApplication.
	presenter := SpPresenter newApplication: app.
	presenter layout: (SpBoxLayout newTopToBottom
		add: presenter;
		yourself).

	self should: [ presenter build ] raise: SpLayoutCycleError
]

{ #category : 'tests' }
SpLayoutCycleDetectionTest >> testIndirectLayoutCycleSignalsError [

	| app presenter layoutA layoutB |
	app := self newStubApplication.
	layoutA := SpBoxLayout newTopToBottom.
	layoutB := SpBoxLayout newLeftToRight.
	layoutA add: layoutB.
	layoutB add: layoutA.
	presenter := SpPresenter newApplication: app.
	presenter layout: layoutA.

	self should: [ presenter build ] raise: SpLayoutCycleError
]

{ #category : 'tests' }
SpLayoutCycleDetectionTest >> testIndirectPresenterCycleSignalsError [

	| app presenterA presenterB |
	app := self newMorphicApplication.
	presenterA := SpPresenter newApplication: app.
	presenterB := SpPresenter newApplication: app.
	presenterA layout: (SpBoxLayout newTopToBottom
		add: presenterB;
		yourself).
	presenterB layout: (SpBoxLayout newTopToBottom
		add: presenterA;
		yourself).

	self should: [ presenterA build ] raise: SpLayoutCycleError
]

{ #category : 'tests' }
SpLayoutCycleDetectionTest >> testSharedSubLayoutDAGDoesNotSignalError [

	| app presenter shared left right main |
	app := self newStubApplication.
	shared := SpBoxLayout newLeftToRight
		add: (SpLabelPresenter newApplication: app);
		yourself.
	left := SpBoxLayout newTopToBottom
		add: shared;
		yourself.
	right := SpBoxLayout newTopToBottom
		add: shared;
		yourself.
	main := SpBoxLayout newLeftToRight
		add: left;
		add: right;
		yourself.
	presenter := SpPresenter newApplication: app.
	presenter layout: main.

	self shouldnt: [ presenter build ] raise: SpLayoutCycleError
]
