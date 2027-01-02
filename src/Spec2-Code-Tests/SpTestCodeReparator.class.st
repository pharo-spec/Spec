"
I repair the code without asking the user: I replace the text of the code by another one. Without a replacement, I act as if the user cancels.
"
Class {
	#name : 'SpTestCodeReparator',
	#superclass : 'OCCodeReparator',
	#instVars : [
		'replacement'
	],
	#category : 'Spec2-Code-Tests',
	#package : 'Spec2-Code-Tests'
}

{ #category : 'menu morph' }
SpTestCodeReparator >> openMenu [

	replacement ifNil: [ ^ false ].
	self requestor owner text: replacement.
	^ true
]

{ #category : 'accessing' }
SpTestCodeReparator >> replacement: aString [

	replacement := aString
]
