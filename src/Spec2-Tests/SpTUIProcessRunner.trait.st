"
I am a trait for test cases that use widgets. I run each test in the UI process of the default backend of Spec, to avoid concurrency issues.

Outside this process, the UI process lays out and draws the windows of a test while the test uses them, so the test can fail randomly. It happens on the CI, where the tests do not run in the UI process.

The tests of Morphic use me too, so they need Morphic as the default backend: with another one, they do not run in the Morphic UI process.
"
Trait {
	#name : 'SpTUIProcessRunner',
	#category : 'Spec2-Tests-Utils',
	#package : 'Spec2-Tests',
	#tag : 'Utils'
}

{ #category : 'running' }
SpTUIProcessRunner >> run [

	^ self runInUIProcess: [ self runInCurrentProcess ]
]

{ #category : 'running' }
SpTUIProcessRunner >> run: aResult [

	^ self runInUIProcess: [ self runInCurrentProcess: aResult ]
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

	^ (SpApplicationBackend findBackendNamed: SpApplication defaultBackendName) runInUIProcess: aBlock
]
