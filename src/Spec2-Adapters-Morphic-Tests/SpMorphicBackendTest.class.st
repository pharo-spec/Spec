"
I test `SpMorphicBackend`: how it evaluates a block in the UI process.
My tests run in the UI process, which is then blocked: it evaluates a block of another process only when a test asks it to do a cycle.
"
Class {
	#name : 'SpMorphicBackendTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'backend'
	],
	#category : 'Spec2-Adapters-Morphic-Tests-Base',
	#package : 'Spec2-Adapters-Morphic-Tests',
	#tag : 'Base'
}

{ #category : 'running' }
SpMorphicBackendTest >> setUp [

	super setUp.
	backend := SpMorphicBackend new.
	(MorphicUIManager uiProcess isNotNil and: [ SpApplication defaultBackendName = #Morphic ]) ifFalse: [ self skip: 'These tests need the Morphic UI process, and Morphic as the default backend' ].
	self assert: backend isRunningInUIProcess
]

{ #category : 'tests' }
SpMorphicBackendTest >> testRunInUIProcessFromAnotherProcess [

	| finished evaluatingProcess result |
	finished := Semaphore new.
	[
		result := backend runInUIProcess: [
			          evaluatingProcess := Processor activeProcess.
			          'value of the block' ].
		finished signal ] forkAt: Processor activePriority + 1.
	self assert: evaluatingProcess isNil.

	MorphicRenderLoop new doOneCycle.

	self deny: (finished waitTimeoutSeconds: 10).
	self assert: evaluatingProcess identicalTo: Processor activeProcess.
	self assert: result equals: 'value of the block'
]

{ #category : 'tests' }
SpMorphicBackendTest >> testRunInUIProcessRaisesAnErrorWhenTheUIProcessIsBlocked [

	| finished isEvaluated error |
	finished := Semaphore new.
	isEvaluated := false.
	[
		[ backend runInUIProcess: [ isEvaluated := true ] startingWithin: 10 milliSeconds ] on: Error do: [ :signaledError | error := signaledError ].
		finished signal ] forkAt: Processor activePriority + 1.

	self deny: (finished waitTimeoutSeconds: 10).
	self assert: error messageText equals: 'The UI process did not start the block in 10 milliseconds'.

	MorphicRenderLoop new doOneCycle.
	self deny: isEvaluated
]
