Class {
	#name : 'SpMorphicTextInputFieldAdapterTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Adapters-Morphic-Tests',
	#package : 'Spec2-Adapters-Morphic-Tests'
}

{ #category : 'helpers' }
SpMorphicTextInputFieldAdapterTest >> newCompletion [

	^ (SpTextCompletion items: [ :typed | #( 'pharo' 'spec' 'spectacle' ) select: [ :each | each beginsWith: typed ] ])
		  completedText: [ :item :typed |
				  '{1}>{2}' format: {
							  typed.
							  item } ];
		  yourself
]

{ #category : 'tests - completion' }
SpMorphicTextInputFieldAdapterTest >> testChoosingAnItemCompletesTheTypedText [

	| presenter entryCompletion |
	presenter := SpTextInputFieldPresenter new.
	entryCompletion := (SpMorphicTextInputFieldAdapter adapt: presenter) entryCompletionFor: self newCompletion.
	self assert: (entryCompletion filteredValuesWith: 'spe') asArray equals: #( 'spec' 'spectacle' ).
	entryCompletion choose: 'spec'.
	self assert: presenter text equals: 'spe>spec'
]

{ #category : 'tests - completion' }
SpMorphicTextInputFieldAdapterTest >> testChoosingAnItemDoesNotShowItAloneFirst [
	"With an entryCompletion:, the field shows the item before running the choose block, and asks for suggestions again"

	| field |
	field := SpRubTextFieldMorph new.
	(SpMorphicTextInputFieldAdapter adapt: SpTextInputFieldPresenter new) setCompletion: self newCompletion to: field.
	field entryCompletion choose: 'spec'.
	self assertEmpty: field text asString
]

{ #category : 'tests - completion' }
SpMorphicTextInputFieldAdapterTest >> testCompletionCanChangeOnceBuilt [

	| presenter adapter |
	presenter := SpTextInputFieldPresenter new.
	presenter completion: self newCompletion.
	adapter := SpMorphicTextInputFieldAdapter adapt: presenter.
	self assert: adapter hasCompletion.
	presenter completion: nil.
	self deny: adapter hasCompletion.
	presenter completion: self newCompletion.
	self assert: adapter hasCompletion
]
