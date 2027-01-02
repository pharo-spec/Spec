Extension { #name : 'SpProgressingProgressBarState' }

{ #category : '*Spec2-Adapters-Morphic' }
SpProgressingProgressBarState >> customizeMorphicBar: aProgressBarMorph [
	self flag: #todo.	"This is not the best solution but we do not know yet what is. Pablo would like to have a minimal version of TaskIt in the image that could be used. But at least this is only in one place and we can update it easily."
	[
	| seenInWorld ownerWindow keepRunning |
	seenInWorld := false.
	ownerWindow := nil.
	keepRunning := true.
	[ keepRunning and: [ self currentValue < 1 ] ] whileTrue: [
		aProgressBarMorph isInWorld
			ifTrue: [
				seenInWorld := true.
				ownerWindow ifNil: [
					ownerWindow := aProgressBarMorph ownerThatIsA: SystemWindow ] ]
			ifFalse: [
				seenInWorld ifTrue: [
					keepRunning := ownerWindow notNil and: [ ownerWindow isInWorld ] ] ].
		keepRunning ifTrue: [
			| value world |
			value := self progression value.
			self currentValue: value.
			world := aProgressBarMorph world ifNil: [
				ownerWindow ifNotNil: [ ownerWindow world ] ].
			world
				ifNotNil: [ world defer: [ aProgressBarMorph value: value ] ]
				ifNil: [ aProgressBarMorph value: value ].
			self refreshDelay wait ] ] ] fork
]

{ #category : '*Spec2-Adapters-Morphic' }
SpProgressingProgressBarState >> customizeMorphicLabel: aLabelMorph [

	aLabelMorph contents: self progression asString
]
