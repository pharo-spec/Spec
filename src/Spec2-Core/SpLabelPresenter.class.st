"
A label presenter displays smalls (or medium) amounts of text.

By default, the text is shown on one line. Send `SpLabelPresenter>>#beWrap` to wrap it over several lines to fit the label's width, or `SpLabelPresenter>>#beEllipsized` to keep it on one line and end it with ""..."" when it does not fit.

_NOTE: In the future, it should be possible to attach another widget to a label, but for now it is not implemented._
"
Class {
	#name : 'SpLabelPresenter',
	#superclass : 'SpAbstractWidgetPresenter',
	#traits : 'SpTDecoratedText + SpTContextMenu',
	#classTraits : 'SpTDecoratedText classTrait + SpTContextMenu classTrait',
	#instVars : [
		'#label => ObservableSlot',
		'#wrap => ObservableSlot',
		'#ellipsized => ObservableSlot'
	],
	#category : 'Spec2-Core-Widgets',
	#package : 'Spec2-Core',
	#tag : 'Widgets'
}

{ #category : 'specs' }
SpLabelPresenter class >> adapterName [

	^ #LabelAdapter
]

{ #category : 'documentation' }
SpLabelPresenter class >> documentFactoryMethodSelector [

	^ #newLabel
]

{ #category : 'specs' }
SpLabelPresenter class >> windowTitle [

	^ 'Label presenter'
]

{ #category : 'api' }
SpLabelPresenter >> beEllipsized [
	"When the label is narrower than its text, show its beginning followed by '...' instead of cutting it. The text stays on one line: the label stops wrapping (see #beWrap)."

	self wrap: false.
	self ellipsized: true
]

{ #category : 'api' }
SpLabelPresenter >> beNotEllipsized [

	self ellipsized: false
]

{ #category : 'api' }
SpLabelPresenter >> beNotWrap [

	self wrap: false
]

{ #category : 'api' }
SpLabelPresenter >> beWrap [

	self ellipsized: false.
	self wrap: true
]

{ #category : 'testing' }
SpLabelPresenter >> canTakeKeyboardFocus [

	^ false
]

{ #category : 'initialization' }
SpLabelPresenter >> defaultColor [

	self flag: #TOREMOVE. "This needs to be removed"
	^ self theme textColor
]

{ #category : 'private' }
SpLabelPresenter >> ellipsized: aBoolean [

	ellipsized := aBoolean
]

{ #category : 'initialization' }
SpLabelPresenter >> initialize [

	super initialize.

	label := ''.
	wrap := false.
	ellipsized := false.
	self whenLabelChangedDo: [ self changed: #getText ]
]

{ #category : 'testing' }
SpLabelPresenter >> isEllipsized [

	^ ellipsized
]

{ #category : 'testing' }
SpLabelPresenter >> isWrap [

	^ wrap
]

{ #category : 'api' }
SpLabelPresenter >> label [
	"Answer the label to be displayed."

	^ label
]

{ #category : 'api' }
SpLabelPresenter >> label: aString [
	"Set the label to be displayed"

	label := aString
]

{ #category : 'localization' }
SpLabelPresenter >> localeChanged [

	super localeChanged.
	self forceUpdateSlot: #label
		
]

{ #category : 'api - events' }
SpLabelPresenter >> whenEllipsizedChangedDo: aBlock [
	"Inform when ellipsized property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #ellipsized whenChangedDo: aBlock
]

{ #category : 'api - events' }
SpLabelPresenter >> whenLabelChangedDo: aBlock [
	"Inform when label property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #label whenChangedDo: aBlock
]

{ #category : 'api - events' }
SpLabelPresenter >> whenWrapChangedDo: aBlock [
	"Inform when wrap property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #wrap whenChangedDo: aBlock
]

{ #category : 'private' }
SpLabelPresenter >> wrap: aBoolean [

	wrap := aBoolean
]
