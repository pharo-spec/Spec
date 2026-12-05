"
I am an abstract test class that makes all my subclass' test run on the UI thread to avoid concurrency issues.
"
Class {
	#name : 'SpBaseTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests-Utils',
	#package : 'Spec2-Tests',
	#tag : 'Utils'
}

{ #category : 'running' }
SpBaseTest >> application [
	self flag: #MorphicReference. 
	^ SpApplication new
		  useBackend: #Morphic;
		  yourself
]

{ #category : 'private' }
SpBaseTest >> performTest [
	"The tests must not change the extent remembered by the presenters for the rest of the system."

	SpPresenter disableExtentRememberingDuring: [ super performTest ]
]

{ #category : 'running' }
SpBaseTest >> run [

	| result |
	self runInUIProcess: [ result := super run ].
	^ result
]

{ #category : 'running' }
SpBaseTest >> run: aResult [

	| result |
	self runInUIProcess: [ result := super run: aResult ].
	^ result
]

{ #category : 'private' }
SpBaseTest >> runInUIProcess: aBlock [
	"I do not ask the UI process to `UIManager default` because it does not know it in a headless image, such as on the CI. But the Morphic UI process runs there too, and would lay out the windows of the test while the test is doing it."

	| uiProcess finished |
	uiProcess := MorphicUIManager uiProcess.
	(uiProcess isNil or: [ uiProcess isTerminated or: [ uiProcess == Processor activeProcess ] ]) ifTrue: [ ^ aBlock value ].

	finished := Semaphore new.
	self currentWorld defer: [ aBlock ensure: [ finished signal ] ].
	finished wait
]
