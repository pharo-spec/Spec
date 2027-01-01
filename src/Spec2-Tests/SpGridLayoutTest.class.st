Class {
	#name : 'SpGridLayoutTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Tests-Layout',
	#package : 'Spec2-Tests',
	#tag : 'Layout'
}

{ #category : 'tests' }
SpGridLayoutTest >> testInitialStatus [
	| layout |

	layout := SpGridLayout new.
	
	self assert: layout isColumnHomogeneous.	
	self deny: layout isRowHomogeneous.
	self assert: layout columnSpacing equals: 10.
	self assert: layout rowSpacing equals: 5.
	self assert: layout borderWidth equals: 20
]

{ #category : 'tests' }
SpGridLayoutTest >> testRemoveForgetsTheCellOfTheElement [

	| layout button |
	layout := SpGridLayout new.
	layout add: (button := SpButtonPresenter new) atPoint: 1 @ 1.

	layout remove: button.

	self should: [ layout atPoint: 1 @ 1 ] raise: KeyNotFound
]
