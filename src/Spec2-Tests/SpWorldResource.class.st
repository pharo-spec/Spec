"
Loading Morphic does not start its UI, and the tests that open windows need one.

If the image has no world, I start the Morphic UI while the tests run: a world, the shortcuts, the UI process, the theme and the fonts. I also give the image blank icons if it has no icon pack. In a full Pharo image I do nothing.
"
Class {
	#name : 'SpWorldResource',
	#superclass : 'TestResource',
	#instVars : [
		'world',
		'previousIcons'
	],
	#category : 'Spec2-Tests-Utils',
	#package : 'Spec2-Tests',
	#tag : 'Utils'
}

{ #category : 'private' }
SpWorldResource >> newBlankIcons [
	"Every icon that is not in the pack is blank. Without an icon pack, blank icons have no size and cannot be scaled"

	| pack |
	pack := ThemeIcons named: 'Spec tests'.
	pack icons at: #blank put: (Form extent: 16 @ 16 depth: 32).
	^ pack
]

{ #category : 'running' }
SpWorldResource >> setUp [

	super setUp.
	self currentWorld ifNotNil: [ ^ self ].

	previousIcons := ThemeIcons current.
	previousIcons hasIcons ifFalse: [ self newBlankIcons beCurrent ].
	MorphicInitialization
		createWorld;
		resetKeymaps;
		startUIProcess;
		useDefaultTheme;
		initializeFonts.
	world := self currentWorld.
	"A new world is too small to show the windows of the tests"
	world extent: 1024 @ 768
]

{ #category : 'running' }
SpWorldResource >> tearDown [

	world ifNotNil: [
		MorphicUIManager new terminateUIProcess.
		self class environment
			at: #World put: nil;
			at: #ActiveWorld put: nil.
		previousIcons beCurrent ].
	super tearDown
]
