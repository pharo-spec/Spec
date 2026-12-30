Class {
	#name : 'SpStubWidgetAdapterTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests',
	#package : 'Spec2-Tests'
}

{ #category : 'tests' }
SpStubWidgetAdapterTest >> testStubButtonListAndMenuAdaptersRespondToPresenterProtocol [

	self shouldnt: [ SpStubButtonAdapter new updateMenu ] raise: MessageNotUnderstood.
	self shouldnt: [ SpStubListAdapter new refreshWidgetHeaderTitle ] raise: MessageNotUnderstood.
	self shouldnt: [ SpStubMenuAdapter new openAt: 0 @ 0 ] raise: MessageNotUnderstood.
	self shouldnt: [ SpStubMenuAdapter new openAtPointer ] raise: MessageNotUnderstood
]
