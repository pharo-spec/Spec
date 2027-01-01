"
I'm a simple dialog to display something during a task proceeds.
"
Class {
	#name : 'SpInformUserDialog',
	#superclass : 'SpStandardDialogPresenter',
	#instVars : [
		'title',
		'label',
		'progressBar',
		'openAction',
		'returnValue'
	],
	#category : 'Spec2-Dialogs',
	#package : 'Spec2-Dialogs'
}

{ #category : 'accessing' }
SpInformUserDialog class >> defaultPreferredExtent [

	^ 600@100
]

{ #category : 'documentation' }
SpInformUserDialog class >> documentFactoryMethodSelector [
	
	^ #newInformUserDuring
]

{ #category : 'examples' }
SpInformUserDialog class >> exampleInformUserDuring2 [

	self new
		title: 'Carefully listen';
		informUserDuring: [
				1 second wait ] 
]

{ #category : 'examples' }
SpInformUserDialog class >> exampleModal [

	self new
		title: 'Example Progress';
		message: 'You are seeing a progress dialog! Press escape!';
		openModal
]

{ #category : 'private - actions' }
SpInformUserDialog >> afterOpenAction [

	openAction ifNil: [ ^ self ].

	[
		[
			returnValue := openAction value.
			self application defer: [ self accept ] ] 
		on: Error fork: [ :e |
			self application defer: [ self cancel ].
			e pass ] 
	] fork
]

{ #category : 'simple dialog helpers' }
SpInformUserDialog >> informUser: aString during: aBlock [ 
	"Pay attention that the aBlock argument does not expect an argument representing the bar.
	Check class side example."
	
	title := aString.
	^ self informUserDuring: [
		aBlock value ]
]

{ #category : 'api' }
SpInformUserDialog >> informUserDuring: aBlock [
	"Inform the user with a title during an execution. 
	Pay attention in this method the block is expecting no argument while in the subclass
	it expects the progress bar.
	Check examples on the class side"
	openAction := aBlock.
	self openModal.
	parentWindow ifNotNil: [
		parentWindow takeKeyboardFocus ].
	
	^ returnValue
]

{ #category : 'initialization' }
SpInformUserDialog >> initialize [

	super initialize.
	self title: 'Listen User'.

]

{ #category : 'initialization' }
SpInformUserDialog >> initializeDialogWindow: aDialogWindowPresenter [
	
	aDialogWindowPresenter whenOpenedDo: [ self afterOpenAction ].
	
	self centerToParentWindow: aDialogWindowPresenter
]

{ #category : 'initialization' }
SpInformUserDialog >> initializePresenters [

	self layout: (SpBoxLayout newTopToBottom
		borderWidth: 5;
		add: (label := self newLabel) expand: false;
		yourself)
]

{ #category : 'api' }
SpInformUserDialog >> label [

	^ label label
]

{ #category : 'api' }
SpInformUserDialog >> label: aString [
	self 
		deprecated: 'use #message: instead'
		transformWith: '`@receiver label: `@arg'
					-> '`@receiver message: `@arg'.

	self message: aString
]

{ #category : 'api' }
SpInformUserDialog >> message: aString [

	self setLabel: aString trimBoth.
	aString ifNotNil: [ label show ]
]

{ #category : 'initialization' }
SpInformUserDialog >> reset [

	self message: ''.
	
]

{ #category : 'api' }
SpInformUserDialog >> setLabel: aString [

	label label: aString
]

{ #category : 'api' }
SpInformUserDialog >> title: aString [

	title := aString
]

{ #category : 'api' }
SpInformUserDialog >> windowTitle [

	^ title
]
