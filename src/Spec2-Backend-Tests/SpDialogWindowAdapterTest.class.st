Class {
	#name : 'SpDialogWindowAdapterTest',
	#superclass : 'SpWindowAdapterTest',
	#instVars : [
		'dialog'
	],
	#category : 'Spec2-Backend-Tests-Base',
	#package : 'Spec2-Backend-Tests',
	#tag : 'Base'
}

{ #category : 'testing' }
SpDialogWindowAdapterTest class >> shouldInheritSelectors [

	^ true
]

{ #category : 'helpers' }
SpDialogWindowAdapterTest >> openWindow [
	"The first window gives the application of the backend to the dialog."

	self openInstance.
	dialog := (SpLabelPresenter newApplication: presenter application) openDialog.
	backendForTest waitUntilUIRedrawed.
	^ dialog
]

{ #category : 'running' }
SpDialogWindowAdapterTest >> tearDown [

	dialog ifNotNil: [ dialog delete ].
	super tearDown
]

{ #category : 'tests' }
SpDialogWindowAdapterTest >> testSimulatedModalDialog [

	| presenterOfDialog modalWindow |
	self openInstance.
	presenterOfDialog := SpTextInputFieldPresenter newApplication: presenter application.
	modalWindow := presenterOfDialog asModalWindow.

	SpWindowSimulateOpenModal
		value: [ :aWindow |
			aWindow presenter text: 'Simulated'.
			aWindow beOk ]
		during: [ modalWindow open ].

	self assert: modalWindow isOk.
	self assert: presenterOfDialog text equals: 'Simulated'
]
