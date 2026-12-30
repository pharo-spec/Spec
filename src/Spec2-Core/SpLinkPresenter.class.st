"
A presenter used to display a link. 
It will display me as a link the user should be able to click and it will open a web page in the user browser.
If there is no `label` set, the `url` will be taken as label aswell. 

By default, the text is shown on one line. Send `SpLinkPresenter>>#beWrap` to wrap it over several lines to fit the link's width.
"
Class {
	#name : 'SpLinkPresenter',
	#superclass : 'SpAbstractWidgetPresenter',
	#traits : 'SpTDecoratedText + SpTContextMenu',
	#classTraits : 'SpTDecoratedText classTrait + SpTContextMenu classTrait',
	#instVars : [
		'#label => ObservableSlot',
		'#action => ObservableSlot',
		'#wrap => ObservableSlot',
		'#url => ObservableSlot'
	],
	#category : 'Spec2-Core-Widgets',
	#package : 'Spec2-Core',
	#tag : 'Widgets'
}

{ #category : 'specs' }
SpLinkPresenter class >> adapterName [
	^ #LinkAdapter
]

{ #category : 'documentation' }
SpLinkPresenter class >> documentExamplesProtocol [
	
	^ #'*Spec2-Morphic-Examples'
]

{ #category : 'api' }
SpLinkPresenter >> action [
	"Answer the action to execute when link is pressed."

	^ action
]

{ #category : 'api' }
SpLinkPresenter >> action: aBlock [
	"Set the action to execute when link is pressed.
	 See also `SpLinkPresenter>>#url:`."

	action := aBlock
]

{ #category : 'api' }
SpLinkPresenter >> beNotWrap [
	"Show the text on one line."

	self wrap: false
]

{ #category : 'api' }
SpLinkPresenter >> beWrap [
	"Show the text over several lines when it does not fit on one."

	self wrap: true
]

{ #category : 'TOREMOVE' }
SpLinkPresenter >> defaultColor [
	^ nil
]

{ #category : 'initialization' }
SpLinkPresenter >> initialize [

	super initialize.

	wrap := false.
	self whenLabelChangedDo: [ self changed: #getText ]
]

{ #category : 'testing' }
SpLinkPresenter >> isWrap [

	^ wrap
]

{ #category : 'api' }
SpLinkPresenter >> label [
	"Answer the label to display as the link"
	
	^ label
]

{ #category : 'api' }
SpLinkPresenter >> label: aString [
	"Set the label to display as the link."

	^ label := aString
]

{ #category : 'localization' }
SpLinkPresenter >> localeChanged [

	super localeChanged.
	self forceUpdateSlot: #label
		
]

{ #category : 'private' }
SpLinkPresenter >> performAction [

	self action value
]

{ #category : 'api' }
SpLinkPresenter >> url [
	"Answer the url to open when link is pressed."

	^ url
]

{ #category : 'api' }
SpLinkPresenter >> url: aString [
	"Set the url to open when link is pressed. Also, it sets action (See `SpLinkPresenter>>#action:` 
	 to open an external browser to the url.
	 If there is no label selected (See `SpLinkPresenter>>#label:`, it sets it to the value 
	 of `aString`."

	url := aString.
	self action: [ WebBrowser openOn: aString ].
	self label ifNil: [ self label: aString ]
]

{ #category : 'api - events' }
SpLinkPresenter >> whenActionChangedDo: aBlock [
	"Inform when action has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #action whenChangedDo: aBlock
]

{ #category : 'api - events' }
SpLinkPresenter >> whenLabelChangedDo: aBlock [
	"Inform when label state has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #label whenChangedDo: aBlock
]

{ #category : 'api - events' }
SpLinkPresenter >> whenUrlChangedDo: aBlock [
	"Inform when url has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #url whenChangedDo: aBlock
]

{ #category : 'api - events' }
SpLinkPresenter >> whenWrapChangedDo: aBlock [
	"Inform when wrap property has changed. 
	 `aBlock` has three optional arguments: 
	 - new value
	 - old value
	 - the announcement triggering this action"

	self property: #wrap whenChangedDo: aBlock
]

{ #category : 'private' }
SpLinkPresenter >> wrap: aBoolean [

	wrap := aBoolean
]
