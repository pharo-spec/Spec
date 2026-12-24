"
I wrap a subscription block for a selection mode so that firing passes the selection mode as the argument while preserving the original block's receiver for #unsubscribe:.
"
Class {
	#name : 'SpSelectionSubscription',
	#superclass : 'Object',
	#instVars : [
		'block',
		'argument'
	],
	#category : 'Spec2-Core-Widgets-Table',
	#package : 'Spec2-Core',
	#tag : 'Widgets-Table'
}

{ #category : 'instance creation' }
SpSelectionSubscription class >> block: aBlock argument: anObject [

	^ self new
		block: aBlock;
		argument: anObject;
		yourself
]

{ #category : 'accessing' }
SpSelectionSubscription >> argument: anObject [

	argument := anObject
]

{ #category : 'accessing' }
SpSelectionSubscription >> block: aBlock [

	block := aBlock
]

{ #category : 'evaluating' }
SpSelectionSubscription >> cull: firstArg cull: secondArg [

	^ block cull: argument
]

{ #category : 'accessing' }
SpSelectionSubscription >> receiver [

	^ block receiver
]
