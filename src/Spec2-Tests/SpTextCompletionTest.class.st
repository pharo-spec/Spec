Class {
	#name : 'SpTextCompletionTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests',
	#package : 'Spec2-Tests'
}

{ #category : 'helpers' }
SpTextCompletionTest >> newCompletion [

	^ SpTextCompletion items: [ :typed | #( 'pharo' 'spec' 'spectacle' ) select: [ :each | each beginsWith: typed ] ]
]

{ #category : 'tests' }
SpTextCompletionTest >> testChosenItemReplacesTheText [

	| input |
	input := SpTextInputFieldPresenter new.
	input text: 'spe'.
	self newCompletion choose: 'spec' after: 'spe' in: input.
	self assert: input text equals: 'spec'
]

{ #category : 'tests' }
SpTextCompletionTest >> testCompletedTextKeepsWhatWasTypedBefore [

	| input |
	input := SpTextInputFieldPresenter new.
	self newCompletion
		completedText: [ :item :typed | (typed copyUpToLast: Character space) , ' ' , item ];
		choose: 'spec' after: 'pharo spe' in: input.
	self assert: input text equals: 'pharo spec'
]

{ #category : 'tests' }
SpTextCompletionTest >> testItemsDependOnTheTypedText [

	self assert: (self newCompletion itemsFor: 'spe') asArray equals: #( 'spec' 'spectacle' ).
	self assert: (self newCompletion itemsFor: 'x') asArray equals: #(  )
]
