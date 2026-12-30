"
I'm a Spec2 backend for the morphic UI framework. See class comment of class `SpApplicationBackend` for more details
"
Class {
	#name : 'SpMorphicBackend',
	#superclass : 'SpApplicationBackend',
	#category : 'Spec2-Adapters-Morphic-Backend',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Backend'
}

{ #category : 'accessing' }
SpMorphicBackend class >> backendName [

	^ #Morphic
]

{ #category : 'private' }
SpMorphicBackend >> adapterBindingsClass [

	^ SpMorphicAdapterBindings
]

{ #category : 'accessing' }
SpMorphicBackend >> componentListClass [

	^ SpComponentListPresenter
]

{ #category : 'accessing' }
SpMorphicBackend >> defaultConfigurationFor: anApplication [

	^ anApplication defaultConfigurationForMorphic
]

{ #category : 'deferred message' }
SpMorphicBackend >> defer: aBlock [

	UIManager default defer: aBlock
]

{ #category : 'accessing' }
SpMorphicBackend >> diffClass [

	^ SpDiffPresenter
]

{ #category : 'accessing' }
SpMorphicBackend >> dropListClass [

	^ SpDropListPresenter
]

{ #category : 'deferred message' }
SpMorphicBackend >> forceDefer: aBlock [

	UIManager default defer: aBlock
]

{ #category : 'ui - dialogs' }
SpMorphicBackend >> inform: aString [
	"If we are not in interactive mode, we log in the stdout. Else we delegate to the Morphic notification"

	Smalltalk isInteractive
		ifTrue: [ 
			GrowlMorph openWithLabel: 'Information' contents: aString ]
		ifFalse: [
			Smalltalk logDuring: [ :aLogger |
	            aLogger
	            		cr; nextPutAll: (String new: 79 withAll: $=);
		            cr; nextPutAll: 'Notice: '; nextPutAll: aString;
		            cr; nextPutAll: (String new: 79 withAll: $=);
		            cr ] ]
]

{ #category : 'ui - dialogs' }
SpMorphicBackend >> inform: aString action: aBlock [
	"If we are not in interactive mode, we log in the stdout. Else we delegate to the Morphic notification"

	Smalltalk isInteractive
		ifTrue: [ 
			(ProvideAnswerNotification signal: aString) ifNotNil: [ :answer | ^ true ].
			(GrowlMorph openWithLabel: 'Information' contents: aString)
				vanishDelay: 2 second;
				actionBlock: aBlock	]
		ifFalse: [
			Smalltalk logDuring: [ :aLogger |
	            aLogger
	            		cr; nextPutAll: (String new: 79 withAll: $=);
		            cr; nextPutAll: 'Notice: '; nextPutAll: aString;
		            cr; nextPutAll: (String new: 79 withAll: $=);
		            cr ] ]
]

{ #category : 'testing' }
SpMorphicBackend >> isRunningInUIProcess [

	^ MorphicUIManager uiProcess == Processor activeProcess
]

{ #category : 'accessing' }
SpMorphicBackend >> listClass [

	^ SpListPresenter
]

{ #category : 'private - notifying' }
SpMorphicBackend >> notifyError: aSpecNotification [

	GrowlMorph
		openWithLabel: 'Error'
		contents: aSpecNotification message
		backgroundColor: GrowlMorph theme dangerBackgroundColor
		labelColor: GrowlMorph theme textColor
]

{ #category : 'private - notifying' }
SpMorphicBackend >> notifyInfo: aSpecNotification [

	GrowlMorph 
		openWithLabel: 'Information' 
		contents: aSpecNotification message
]

{ #category : 'running' }
SpMorphicBackend >> runInUIProcess: aBlock [
	"A busy UI process can be late, but not by one minute."

	^ self runInUIProcess: aBlock startingWithin: 1 minute
]

{ #category : 'running' }
SpMorphicBackend >> runInUIProcess: aBlock startingWithin: aDuration [
	"Raise an error if the UI process does not start aBlock within aDuration, because it can be blocked. aBlock is then never evaluated. Once started, aBlock can take as long as it needs.
	I do not use `UIManager default` because it does not know the UI process in a headless image, such as on the CI. But this process runs there too, and lays out the windows."

	| uiProcess finished result isStartedOrCancelled |
	uiProcess := MorphicUIManager uiProcess.
	(uiProcess isNil or: [ uiProcess isTerminated or: [ self isRunningInUIProcess ] ]) ifTrue: [ ^ aBlock value ].

	finished := Semaphore new.
	"Both processes read this variable and set it without a message send in between, so they cannot both see false."
	isStartedOrCancelled := false.
	self currentWorld defer: [
		isStartedOrCancelled ifFalse: [
			isStartedOrCancelled := true.
			[ result := aBlock value ] ensure: [ finished signal ] ] ].
	[ finished waitTimeoutMilliseconds: aDuration asMilliSeconds ] whileTrue: [
		isStartedOrCancelled ifFalse: [
			isStartedOrCancelled := true.
			^ self error: 'The UI process did not start the block in ' , aDuration humanReadablePrintString ] ].
	^ result
]

{ #category : 'display' }
SpMorphicBackend >> showWaitCursorWhile: aBlock inApplication: anApplication [

	Cursor wait showWhile: aBlock
]

{ #category : 'accessing' }
SpMorphicBackend >> tableClass [

	^ SpTablePresenter
]

{ #category : 'accessing' }
SpMorphicBackend >> treeClass [

	^ SpTreePresenter	
]

{ #category : 'accessing' }
SpMorphicBackend >> treeTableClass [

	^ SpTreeTablePresenter
]
