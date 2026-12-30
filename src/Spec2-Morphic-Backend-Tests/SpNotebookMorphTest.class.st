"
I test `SpNotebookMorph`: what it announces to its users, such as the system browser, which do not use the presenter of the notebook.
"
Class {
	#name : 'SpNotebookMorphTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Backend-Tests-Support',
	#package : 'Spec2-Morphic-Backend-Tests',
	#tag : 'Support'
}

{ #category : 'tests' }
SpNotebookMorphTest >> testSelectingATabAnnouncesTheOldPageAndTheNewPage [

	| notebook change |
	notebook := SpNotebookMorph new.
	#( 'First' 'Second' ) do: [ :title | notebook addLazyPage: [ Morph new ] label: title model: title ].
	notebook tabSelectorMorph selectedIndex: 1.
	notebook announcer when: SpNotebookPageChanged do: [ :announcement | change := announcement ] for: self.

	notebook tabSelectorMorph selectedIndex: 2.

	self assert: change oldPage identicalTo: notebook pages first.
	self assert: change page identicalTo: notebook pages second
]
