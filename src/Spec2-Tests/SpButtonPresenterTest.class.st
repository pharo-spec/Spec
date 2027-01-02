"
SUnit tests for Button model
"
Class {
	#name : 'SpButtonPresenterTest',
	#superclass : 'SpAbstractButtonPresenterTest',
	#category : 'Spec2-Tests-Core-Widgets',
	#package : 'Spec2-Tests',
	#tag : 'Core-Widgets'
}

{ #category : 'accessing' }
SpButtonPresenterTest >> classToTest [

	^ SpButtonPresenter
]

{ #category : 'accessing' }
SpButtonPresenterTest >> morph [

	^ presenter adapter widget
]

{ #category : 'tests' }
SpButtonPresenterTest >> testAction [

	| actionExecuted |
	actionExecuted := false.
	presenter action: [ actionExecuted := true ].

	self openInstance.
	self deny: actionExecuted.

	presenter adapter action.
	self assert: actionExecuted
]

{ #category : 'tests' }
SpButtonPresenterTest >> testAskBeforeChanging [

	| state |

	self assert: presenter askBeforeChanging not.
	self openInstance.
	state := presenter adapter askBeforeChanging.
	self assert: state not.
	presenter askBeforeChanging: true.
	state := presenter adapter askBeforeChanging.
	self assert: state
]

{ #category : 'tests' }
SpButtonPresenterTest >> testClickDoesNotExecuteActionWhenButtonIsDisabled [

	| actionExecuted |
	actionExecuted := false.

	presenter action: [ actionExecuted := true ].
	self openInstance.
	self deny: actionExecuted.

	presenter enabled: false.
	presenter click.
	self deny: actionExecuted.

	presenter enabled: true.
	presenter click.
	self assert: actionExecuted
]

{ #category : 'tests' }
SpButtonPresenterTest >> testContextMenu [
	| menu changed |
	
	self assert: presenter contextMenu isNil.
	menu := SpMenuPresenter new.
	changed := false.
	presenter whenMenuChangedDo: [ 
		changed := true. ].
	presenter contextMenu: menu.
	self assert: presenter contextMenu equals: menu.
	self assert: changed
]

{ #category : 'tests' }
SpButtonPresenterTest >> testEnabled [
	self assert: presenter isEnabled.
	self openInstance.
	self assert: self morph enabled.
	presenter enabled: false.
	self deny: self morph enabled
]

{ #category : 'tests' }
SpButtonPresenterTest >> testEnabledWithBlock [

	| flag actionExecuted |
	flag := false.
	actionExecuted := false.
	presenter
		enabled: [ flag ];
		action: [ actionExecuted := true ].
	self deny: presenter isEnabled.

	self openInstance.
	self deny: self morph enabled.
	presenter click.
	self deny: actionExecuted.

	flag := true.
	self assert: presenter isEnabled.
	presenter click.
	self assert: actionExecuted.

	presenter enabled: [ false ].
	self deny: presenter isEnabled.
	self deny: self morph enabled
]

{ #category : 'tests' }
SpButtonPresenterTest >> testWhenActionChangedDo [

	| actionModified newBlock oldBlock |

	actionModified := false.
	newBlock := [ 1 ].
	oldBlock := presenter action.

	self deny: actionModified.

	presenter whenActionChangedDo: [ :new :old |
		self assert: old equals: oldBlock.
		self assert: new equals: newBlock.
		actionModified := true ].

	self openInstance.
	self deny: actionModified.

	presenter action: newBlock.
	self assert: actionModified
]

{ #category : 'tests' }
SpButtonPresenterTest >> testWhenActionPerformedDo [

	| actionExecuted actionPerformed |
	actionExecuted := false.
	actionPerformed := false.
	presenter action: [ actionExecuted := true ].
	presenter whenActionPerformedDo: [ actionPerformed := true ].

	self openInstance.
	self deny: actionExecuted.
	self deny: actionPerformed.

	presenter adapter action.
	self assert: actionExecuted.
	self assert: actionPerformed

]

{ #category : 'tests' }
SpButtonPresenterTest >> testWhenActionPerformedDoAfterAction [

	| actionExecuted actionPerformed |
	actionExecuted := 0.
	actionPerformed := 0.
	presenter action: [ actionExecuted := Time microsecondClockValue. 1 milliSecond wait  ].
	presenter whenActionPerformedDo: [ actionPerformed := Time microsecondClockValue ].

	self openInstance.
	self assert: actionExecuted equals: 0.
	self assert: actionPerformed equals: 0.

	presenter adapter action.
	self assert: actionExecuted < actionPerformed.
]

{ #category : 'tests' }
SpButtonPresenterTest >> testWhenStateChangedDo [

	presenter whenStateChangedDo: [ :new :old | self deny: old. self assert: new ].

	self deny: presenter state.

	self openInstance.
	presenter state: true.

	self assert: presenter state 
]
