"
I am a trait for test cases that use widgets. I run each test in the Morphic UI process, to avoid concurrency issues.

Outside this process, the UI process lays out and draws the windows of a test while the test uses them, so the test can fail randomly. It happens on the CI, where the tests do not run in the UI process.
"
Trait {
	#name : 'SpTUIProcessRunner',
	#category : 'Spec2-Tests-Utils',
	#package : 'Spec2-Tests',
	#tag : 'Utils'
}

{ #category : 'running' }
SpTUIProcessRunner >> run [

	| result |
	self runInUIProcess: [ result := self runInCurrentProcess ].
	^ result
]

{ #category : 'running' }
SpTUIProcessRunner >> run: aResult [

	| result |
	self runInUIProcess: [ result := self runInCurrentProcess: aResult ].
	^ result
]

{ #category : 'private' }
SpTUIProcessRunner >> runInCurrentProcess [
	"The super send is not in the block of #run because the VM crashes on a super send in a block of a trait method."

	^ super run
]

{ #category : 'private' }
SpTUIProcessRunner >> runInCurrentProcess: aResult [
	"The super send is not in the block of #run: because the VM crashes on a super send in a block of a trait method."

	^ super run: aResult
]

{ #category : 'private' }
SpTUIProcessRunner >> runInUIProcess: aBlock [
	"I do not ask the UI process to `UIManager default` because it does not know it in a headless image, such as on the CI. But the Morphic UI process runs there too, and would lay out the windows of the test while the test is doing it."

	| uiProcess finished |
	uiProcess := MorphicUIManager uiProcess.
	(uiProcess isNil or: [ uiProcess isTerminated or: [ uiProcess == Processor activeProcess ] ]) ifTrue: [ ^ aBlock value ].

	finished := Semaphore new.
	self currentWorld defer: [ aBlock ensure: [ finished signal ] ].
	finished wait
]
