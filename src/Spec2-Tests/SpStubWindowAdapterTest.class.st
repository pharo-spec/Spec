Class {
	#name : 'SpStubWindowAdapterTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests',
	#package : 'Spec2-Tests'
}

{ #category : 'tests' }
SpStubWindowAdapterTest >> testStubWindowAdapterRespondsToWindowPresenterProtocol [

	| adapter |
	adapter := SpStubWindowAdapter new.
	self shouldnt: [ adapter activate ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter centered ] raise: MessageNotUnderstood.
	self assert: adapter isMaximized equals: false.
	self assert: adapter isMinimized equals: false.
	self assert: adapter isTopWindow equals: false.
	self assert: adapter lastPresenterFocused isNil.
	self shouldnt: [ adapter maximize ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter minimize ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter rebuildWithSpecLayout: nil ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter restore ] raise: MessageNotUnderstood.
	self assert: adapter size equals: 0 @ 0
]
