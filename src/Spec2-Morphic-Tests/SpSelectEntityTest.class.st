Class {
	#name : 'SpSelectEntityTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Morphic-Tests',
	#package : 'Spec2-Morphic-Tests'
}

{ #category : 'tests' }
SpSelectEntityTest >> testWhenDisplaySymbolChanged [

	| presenter received |
	presenter := SpSelectEntity new.
	received := OrderedCollection new.
	presenter whenDisplaySymbolChanged: [ :aSymbol | received add: aSymbol ].

	presenter displaySymbol: #asString.

	self assert: presenter displaySymbol equals: #asString.
	self assert: received asArray equals: #( #asString )
]
