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
SpBaseTest >> describeProcess: aProcess [

	^ String streamContents: [ :stream |
		  stream
			  print: aProcess name;
			  nextPutAll: ' #';
			  print: aProcess identityHash;
			  nextPutAll: ' priority=';
			  print: aProcess priority;
			  nextPutAll: ' suspended=';
			  print: aProcess isSuspended ]
]

{ #category : 'private' }
SpBaseTest >> logProcessesOnError: anError [
	"Temporary diagnostic for flaky UI tests on the CI: print on stdout which process the test runs in and what every other process is doing when the test signals anError."

	[
		| stream uiProcess |
		stream := Stdio stdout.
		uiProcess := MorphicUIManager uiProcess.
		stream
			nextPutAll: '=== SpBaseTest diagnostic: ';
			print: self;
			nextPutAll: ' signalled ';
			print: anError;
			lf;
			nextPutAll: 'Active process: ';
			nextPutAll: (self describeProcess: Processor activeProcess);
			nextPutAll: ' isUIProcess=';
			print: Processor activeProcess == uiProcess;
			lf;
			nextPutAll: 'UI process: ';
			nextPutAll: (uiProcess ifNil: [ 'nil' ] ifNotNil: [ self describeProcess: uiProcess ]);
			lf.
		Process allSubInstances reject: [ :process | process isTerminated or: [ process == Processor activeProcess ] ] thenDo: [ :process |
			stream
				nextPutAll: '--- ';
				nextPutAll: (self describeProcess: process);
				lf.
			self printStackOf: process suspendedContext on: stream ].
		stream
			nextPutAll: '=== End of SpBaseTest diagnostic';
			lf;
			flush ] on: Error do: [ :diagnosticError |
			Stdio stdout
				nextPutAll: 'SpBaseTest diagnostic failed: ';
				print: diagnosticError;
				lf;
				flush ]
]

{ #category : 'private' }
SpBaseTest >> performTest [
	"The tests must not change the extent remembered by the presenters for the rest of the system."

	SpPresenter disableExtentRememberingDuring: [
		[ super performTest ] on: Error do: [ :error |
			self logProcessesOnError: error.
			error pass ] ]
]

{ #category : 'private' }
SpBaseTest >> printStackOf: aContext on: aStream [

	| context depth |
	context := aContext.
	depth := 0.
	[ context isNotNil and: [ depth < 40 ] ] whileTrue: [
		aStream
			nextPut: Character tab;
			print: context;
			lf.
		context := context sender.
		depth := depth + 1 ]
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
