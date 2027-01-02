"
I am a dynamic variable that tracks layouts and presenters currently being built on the active call stack to detect cyclic layout hierarchies and prevent infinite recursion.
"
Class {
	#name : 'SpBuildingLayouts',
	#superclass : 'DynamicVariable',
	#category : 'Spec2-Layout',
	#package : 'Spec2-Layout'
}

{ #category : 'evaluating' }
SpBuildingLayouts class >> building: anObject during: aBlock [

	| stack |
	stack := self value.
	stack ifNil: [
		^ self
			value: (IdentitySet with: anObject)
			during: aBlock ].
	(stack includes: anObject) ifTrue: [
		SpLayoutCycleError signal: 'Cycle detected while building layout: ' , anObject printString ].
	stack add: anObject.
	^ aBlock ensure: [ stack remove: anObject ifAbsent: [ ] ]
]

{ #category : 'testing' }
SpBuildingLayouts class >> checkCycleFor: anObject [

	| stack |
	stack := self value.
	(stack notNil and: [ stack includes: anObject ]) ifTrue: [
		SpLayoutCycleError signal: 'Cycle detected while building layout: ' , anObject printString ]
]

{ #category : 'testing' }
SpBuildingLayouts class >> checkNoOwnerCycleFor: aChildPresenter owner: aParentPresenter [

	| current visited |
	current := aParentPresenter.
	visited := IdentitySet new.
	[ current notNil and: [ (visited includes: current) not ] ] whileTrue: [
		current == aChildPresenter ifTrue: [
			SpLayoutCycleError signal: 'Cycle detected while building layout: ' , aChildPresenter printString ].
		visited add: current.
		current := (current respondsTo: #owner)
			ifTrue: [ current owner ]
			ifFalse: [ nil ] ]
]
