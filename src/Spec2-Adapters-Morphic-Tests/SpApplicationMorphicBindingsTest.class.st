"
I test that an application uses the adapter bindings of Morphic when Morphic is its backend.
"
Class {
	#name : 'SpApplicationMorphicBindingsTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Adapters-Morphic-Tests',
	#package : 'Spec2-Adapters-Morphic-Tests'
}

{ #category : 'tests' }
SpApplicationMorphicBindingsTest >> testAdapterBindings [

	| application |
	application := SpMockApplication new.
	self assert: application adapterBindings class equals: SpStubAdapterBindings.
	application useBackend: #Morphic.
	self assert: application adapterBindings class equals: SpMorphicAdapterBindings
]
