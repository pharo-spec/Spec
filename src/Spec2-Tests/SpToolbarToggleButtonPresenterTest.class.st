"
A SpToolBarToggleButtonTest is a test class for testing the behavior of SpToolBarToggleButton
"
Class {
	#name : 'SpToolbarToggleButtonPresenterTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests-Core-Widgets',
	#package : 'Spec2-Tests',
	#tag : 'Core-Widgets'
}

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testBecomeSelectedWhenToggledAndUnselected [
	| toggleButton |
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton beSelected.
	self assert: toggleButton isSelected.
	
	toggleButton toggle.
	
	self deny: toggleButton isSelected.
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testBecomeUnselectedWhenToggledAndSelected [
	| toggleButton |
	toggleButton := SpToolbarToggleButtonPresenter new.
	self deny: toggleButton isSelected.
		
	toggleButton toggle.
	
	self assert: toggleButton isSelected.

]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testClickChangesTheStateBeforeTheActionRuns [

	| toggleButton stateInAction |
	stateInAction := false.
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton action: [ stateInAction := toggleButton state ].

	toggleButton click.

	self assert: stateInAction
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testClickWithoutActionTogglesTheButton [

	| toggleButton |
	toggleButton := SpToolbarToggleButtonPresenter new.

	toggleButton click.
	self assert: toggleButton isSelected.

	toggleButton click.
	self deny: toggleButton isSelected
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testSelectedBlockExecutedWhenBecomeSelected [

	| toggleButton selectedBlockExecuted |
	selectedBlockExecuted := false.
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton whenActivatedDo: [ selectedBlockExecuted := true ].

	toggleButton beSelected.

	self assert: selectedBlockExecuted
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testSelectedBlockNotExecutedWhenAlreadySelectedAndUnselectedTriggered [

	| toggleButton selectedBlockExecuted |
	selectedBlockExecuted := false.
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton beSelected.
	toggleButton whenActivatedDo: [ selectedBlockExecuted := true ].

	toggleButton beSelected.

	self deny: selectedBlockExecuted
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testSelectedBlockNotExecutedWhenBecomeUnselected [

	| toggleButton selectedBlockExecuted |
	selectedBlockExecuted := false.
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton beSelected.
	toggleButton whenActivatedDo: [ selectedBlockExecuted := true ].

	toggleButton beUnselected.

	self deny: selectedBlockExecuted
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testToggleBlockExecutedWhenToggled [
	| toggleButton toggled |
	toggled := false.
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton whenToggledDo: [ toggled := true ].
	
	toggleButton toggle.
	
	self assert: toggled
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testUnselectedBlockExecutedWhenBecomeUnselected [

	| toggleButton unselectedBlockExecuted |
	unselectedBlockExecuted := false.
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton beSelected.
	toggleButton whenDeactivatedDo: [ unselectedBlockExecuted := true ].

	toggleButton beUnselected.

	self assert: unselectedBlockExecuted
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testUnselectedBlockNotExecutedWhenAlreadyUnselectedAndUnselectedTriggered [

	| toggleButton unselectedBlockExecuted |
	unselectedBlockExecuted := false.
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton beUnselected.
	toggleButton whenDeactivatedDo: [ unselectedBlockExecuted := true ].

	toggleButton beUnselected.

	self deny: unselectedBlockExecuted
]

{ #category : 'tests' }
SpToolbarToggleButtonPresenterTest >> testUnselectedBlockNotExecutedWhenBecomeSelected [

	| toggleButton unselectedBlockExecuted |
	unselectedBlockExecuted := false.
	toggleButton := SpToolbarToggleButtonPresenter new.
	toggleButton beUnselected.
	toggleButton whenDeactivatedDo: [ unselectedBlockExecuted := true ].

	toggleButton beSelected.

	self deny: unselectedBlockExecuted
]
