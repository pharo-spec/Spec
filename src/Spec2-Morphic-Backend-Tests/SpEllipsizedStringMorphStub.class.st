"
I count how many times my shown text is computed.
"
Class {
	#name : 'SpEllipsizedStringMorphStub',
	#superclass : 'SpEllipsizedStringMorph',
	#instVars : [
		'shownContentsCount'
	],
	#category : 'Spec2-Morphic-Backend-Tests',
	#package : 'Spec2-Morphic-Backend-Tests'
}

{ #category : 'initialization' }
SpEllipsizedStringMorphStub >> initialize [

	super initialize.
	shownContentsCount := 0
]

{ #category : 'accessing' }
SpEllipsizedStringMorphStub >> shownContents [

	shownContentsCount := shownContentsCount + 1.
	^ super shownContents
]

{ #category : 'accessing' }
SpEllipsizedStringMorphStub >> shownContentsCount [

	^ shownContentsCount
]
