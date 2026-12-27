"
A presenter to handle a single line of text.

"
Class {
	#name : 'SpTextInputFieldPresenter',
	#superclass : 'SpAbstractTextPresenter',
	#instVars : [
		'#entryCompletion => ObservableSlot',
		'#isPassword => ObservableSlot',
		'#maxLength => ObservableSlot',
		'#completion => ObservableSlot'
	],
	#category : 'Spec2-Core-Widgets',
	#package : 'Spec2-Core',
	#tag : 'Widgets'
}

{ #category : 'specs' }
SpTextInputFieldPresenter class >> adapterName [

	^ #TextInputFieldAdapter
]

{ #category : 'api' }
SpTextInputFieldPresenter >> bePassword [
	"Set this input text as a password editor."
	
	self bePassword: true
]

{ #category : 'private' }
SpTextInputFieldPresenter >> bePassword: aBoolean [
	
	isPassword := aBoolean
]

{ #category : 'api' }
SpTextInputFieldPresenter >> beText [
	"Set this input text as a text editor."

	self bePassword: false
]

{ #category : 'api' }
SpTextInputFieldPresenter >> completion [
	"Answer the `SpTextCompletion` used to suggest text while typing, or nil"

	^ completion
]

{ #category : 'api' }
SpTextInputFieldPresenter >> completion: aTextCompletion [
	"Set the `SpTextCompletion` used to suggest text while typing (nil to suggest nothing). 
	 Unlike `entryCompletion:`, it does not depend on the backend."

	completion := aTextCompletion
]

{ #category : 'api' }
SpTextInputFieldPresenter >> entryCompletion [
	"Return an entry completion used to suggest text while typing"

	^ entryCompletion
]

{ #category : 'api' }
SpTextInputFieldPresenter >> entryCompletion: anEntryCompletion [
	"Set an entry completion used to suggest text while typing"

	entryCompletion := anEntryCompletion
]

{ #category : 'initialization' }
SpTextInputFieldPresenter >> initialize [
	super initialize.

	maxLength := 0.
	isPassword := false.
	self beEditable
]

{ #category : 'testing' }
SpTextInputFieldPresenter >> isEditable [
	"Answer true if edition is allowed (component is NOT readonly)"

	^ editable
]

{ #category : 'testing' }
SpTextInputFieldPresenter >> isPassword [
	"Answer true if input field will be shown as a password (hiding characters)."
	
	^ isPassword
]

{ #category : 'api' }
SpTextInputFieldPresenter >> maxLength [
	"Answer maximum allowed length (if set)"

	^ maxLength
]

{ #category : 'api' }
SpTextInputFieldPresenter >> maxLength: anInteger [ 
	"Set maximum allowed length."
	
	maxLength := anInteger.
	self updateText.
]

{ #category : 'api' }
SpTextInputFieldPresenter >> removeEntryCompletion [
	"Remove the entry completion"
	
	self entryCompletion: nil
]

{ #category : 'api - focus' }
SpTextInputFieldPresenter >> takeKeyboardFocusWithoutSelecting [
	"Causes this presenter to have the keyboard focus for the window it's inside. 
	 Unlike `takeKeyboardFocus` this method will not select the text inside."

	self flag: #MorphicMissing.
	self withAdapterDo: [ :anAdapter | 
		anAdapter takeKeyboardFocusWithoutSelecting ]
]

{ #category : 'api' }
SpTextInputFieldPresenter >> text: aString [
	"Set input text contents."
	| truncatedText |

	truncatedText := self maxLength = 0
		ifTrue: [ aString ]
		ifFalse: [ aString first: (self maxLength min: aString size) ].
	super text: truncatedText
]

{ #category : 'api' }
SpTextInputFieldPresenter >> updateText [
	"Update text but applying lenght constraints"
	
	self text: self text.
]

{ #category : 'api - events' }
SpTextInputFieldPresenter >> whenCompletionChangedDo: aBlock [
	"Inform when completion property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #completion whenChangedDo: aBlock
]

{ #category : 'api - events' }
SpTextInputFieldPresenter >> whenEntryCompletionChangedDo: aBlock [
	"Inform when entryCompletion property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #entryCompletion whenChangedDo: aBlock
]

{ #category : 'api - events' }
SpTextInputFieldPresenter >> whenMaxLengthChangedDo: aBlockClosure [ 
	"Inform when maxLength property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"
	
	self property: #maxLength whenChangedDo: aBlockClosure
]

{ #category : 'api - events' }
SpTextInputFieldPresenter >> whenPasswordChangedDo: aBlockClosure [ 
	"Inform when password property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"
	
	self property: #isPassword whenChangedDo: aBlockClosure
]

{ #category : 'api - events' }
SpTextInputFieldPresenter >> whenSubmitDo: aBlock [
	"This method will add a 'submit' event to the widget. It will react when user 
	 presses <meta+s> key (this is for historical reasons), and with enter (cr).
	 `aBlock` receives one argument (the submited text)"

	self ensureInternalActions 
		addShortcutWith: [ :action | action 
			shortcutKey: SpAcceptChangesCommand defaultShortcutKey | Character cr asKeyCombination;
			action: [ aBlock value: self text ] ]
]
