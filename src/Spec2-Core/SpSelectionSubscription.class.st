"
I wrap a subscription block for a selection mode so that firing passes the current selection mode as the argument while preserving the original block's receiver for #unsubscribe:.
"
Class {
	#name : 'SpSelectionSubscription',
	#superclass : 'Object',
	#instVars : [
		'block',
		'argumentBlock'
	],
	#category : 'Spec2-Core-Widgets-Table',
	#package : 'Spec2-Core',
	#tag : 'Widgets-Table'
}

{ #category : 'instance creation' }
SpSelectionSubscription class >> block: aBlock argument: anObject [

	^ self block: aBlock argumentBlock: [ anObject ]
]

{ #category : 'instance creation' }
SpSelectionSubscription class >> block: aBlock argumentBlock: anArgumentBlock [

	^ self new
		block: aBlock;
		argumentBlock: anArgumentBlock;
		yourself
]

{ #category : 'accessing' }
SpSelectionSubscription >> argumentBlock: aBlock [

	argumentBlock := aBlock
]

{ #category : 'accessing' }
SpSelectionSubscription >> block: aBlock [

	block := aBlock
]

{ #category : 'evaluating' }
SpSelectionSubscription >> cull: firstArg cull: secondArg [

	^ block cull: argumentBlock value
]

{ #category : 'accessing' }
SpSelectionSubscription >> receiver [

	^ block receiver
]
