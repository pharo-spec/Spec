Extension { #name : 'SpTActionContainer' }

{ #category : '*Spec2-Commander2' }
SpTActionContainer >> actionsWith: aBlock [
	| actionGroup |

	actionGroup := SpActionGroup new beRoot.
	aBlock value: actionGroup.
	self actions: actionGroup
]

{ #category : '*Spec2-Commander2' }
SpTActionContainer >> addActionGroupWith: aBlock [
	"WARNING. Defining action in presenters that are not able to grab the keyboard focus 
	 is mostly useless (because they will never have the focus to answer to). 
	 Shortcut actions, however, can be installed and they will be available in children 
	 presenters when they are focused."
	| commandGroup |

	commandGroup := SpActionGroup new.	
	commandGroup beDisplayedAsGroup.
	aBlock value: commandGroup.
	self actions: commandGroup
]

{ #category : '*Spec2-Commander2' }
SpTActionContainer >> ensureActions [

	^ userActionGroup ifNil: [
		userActionGroup := SpActionGroup new 
			name: #userActionGroup;
			beRoot ]
]

{ #category : '*Spec2-Commander2' }
SpTActionContainer >> ensureInternalActions [

	^ internalActionGroup ifNil: [
		internalActionGroup := SpActionGroup new 
			name: #internalActionGroup;
			beRoot ]
]
