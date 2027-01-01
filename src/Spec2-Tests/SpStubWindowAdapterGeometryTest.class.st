Class {
	#name : 'SpStubWindowAdapterGeometryTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests',
	#package : 'Spec2-Tests'
}

{ #category : 'tests' }
SpStubWindowAdapterGeometryTest >> testStubWindowAdapterRespondsToGeometryProtocol [

	| adapter |
	adapter := SpStubWindowAdapter new.
	self shouldnt: [ adapter centeredRelativeTo: nil ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter moveTo: 100 @ 100 ] raise: MessageNotUnderstood.
	self shouldnt: [ adapter resize: 400 @ 300 ] raise: MessageNotUnderstood
]
