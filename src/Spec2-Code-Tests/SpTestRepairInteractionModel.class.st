"
I repair the undeclared variables with a `SpTestCodeReparator`, without asking the user.
"
Class {
	#name : 'SpTestRepairInteractionModel',
	#superclass : 'SpCodeScriptingInteractionModel',
	#instVars : [
		'replacement',
		'interactive'
	],
	#category : 'Spec2-Code-Tests',
	#package : 'Spec2-Code-Tests'
}

{ #category : 'initialization' }
SpTestRepairInteractionModel >> initialize [

	super initialize.
	interactive := true
]

{ #category : 'testing' }
SpTestRepairInteractionModel >> interactive [

	^ interactive
]

{ #category : 'accessing' }
SpTestRepairInteractionModel >> interactive: aBoolean [

	interactive := aBoolean
]

{ #category : 'accessing' }
SpTestRepairInteractionModel >> replacement: aString [

	replacement := aString
]

{ #category : 'interactive error protocol' }
SpTestRepairInteractionModel >> undeclaredVariableReparatorWithNode: aNode [

	^ SpTestCodeReparator new
		  node: aNode;
		  replacement: replacement;
		  yourself
]
