Class {
	#name : 'SpMorphicProgressBarProgressingTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'tests' }
SpMorphicProgressBarProgressingTest >> testProgressingContinuesAcrossNotebookPageSwitch [

	| ticks notebook bar other window ticksAfterSwitchBack |
	ticks := 0.
	bar := SpProgressBarPresenter new
		progress: [ ticks := ticks + 1. 0.5 ]
		every: 10 milliSeconds.
	other := SpLabelPresenter new label: 'Other'; yourself.
	notebook := SpNotebookPresenter new.
	notebook addPageTitle: 'Bar' provider: [ bar ].
	notebook addPageTitle: 'Other' provider: [ other ].
	window := notebook open.
	[
		50 milliSeconds wait.
		notebook selectPageIndex: 2.
		50 milliSeconds wait.
		notebook selectPageIndex: 1.
		ticksAfterSwitchBack := ticks.
		60 milliSeconds wait.
		self assert: ticks > ticksAfterSwitchBack ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicProgressBarProgressingTest >> testProgressingContinuesAcrossWindowCollapseAndExpand [

	| ticks bar window sysWin ticksAfterExpand |
	ticks := 0.
	bar := SpProgressBarPresenter new
		progress: [ ticks := ticks + 1. 0.5 ]
		every: 10 milliSeconds.
	window := bar open.
	[
		50 milliSeconds wait.
		sysWin := window adapter widget.
		sysWin collapseOrExpand.
		50 milliSeconds wait.
		sysWin collapseOrExpand.
		ticksAfterExpand := ticks.
		60 milliSeconds wait.
		self assert: ticks > ticksAfterExpand ]
		ensure: [ window close ]
]

{ #category : 'tests' }
SpMorphicProgressBarProgressingTest >> testProgressingProcessStopsWhenWindowCloses [

	| ticks bar window ticksAfterClose |
	ticks := 0.
	bar := SpProgressBarPresenter new
		progress: [ ticks := ticks + 1. 0.5 ]
		every: 10 milliSeconds.
	window := bar open.
	[
		50 milliSeconds wait.
		self assert: ticks > 0 ]
		ensure: [ window close ].
	"Wait one refresh cycle for any in-flight iteration to observe the closed window"
	40 milliSeconds wait.
	ticksAfterClose := ticks.
	80 milliSeconds wait.
	self assert: ticks equals: ticksAfterClose
]

{ #category : 'tests' }
SpMorphicProgressBarProgressingTest >> testProgressingUpdatesMorphInUIProcess [

	| morphClass morph state progressionProcess |
	morphClass := ProgressBarMorph newAnonymousSubclass.
	morphClass addInstVarNamed: 'updateProcesses'.
	morphClass compile: 'updateProcesses ^ updateProcesses ifNil: [ updateProcesses := OrderedCollection new ]'.
	morphClass compile: 'value: aNumber self updateProcesses add: Processor activeProcess. ^ super value: aNumber'.
	morph := morphClass new.
	morph openInWorld.
	[
		progressionProcess := nil.
		state := SpProgressingProgressBarState
			progression: [ progressionProcess := Processor activeProcess. 1 ]
			every: 10 milliSeconds.
		state customizeMorphicBar: morph.
		50 milliSeconds wait.
		self assert: progressionProcess isNotNil.
		self assert: progressionProcess ~~ Processor activeProcess.
		self currentWorld doOneCycle.
		self deny: morph updateProcesses isEmpty.
		self assert: (morph updateProcesses allSatisfy: [ :each | each ~~ progressionProcess ]).
		UIManager default uiProcess ifNotNil: [ :uiProc |
			self assert: (morph updateProcesses allSatisfy: [ :each | each == uiProc ]) ] ]
		ensure: [ morph delete ]
]
