"
I am an abstract test class that makes all my subclass' test run on the UI thread to avoid concurrency issues.
"
Class {
	#name : 'SpBaseTest',
	#superclass : 'TestCase',
	#traits : 'SpTUIProcessRunner',
	#classTraits : 'SpTUIProcessRunner classTrait',
	#category : 'Spec2-Tests-Utils',
	#package : 'Spec2-Tests',
	#tag : 'Utils'
}

{ #category : 'running' }
SpBaseTest >> application [

	^ SpApplication new
		  useBackend: #Morphic;
		  yourself
]
