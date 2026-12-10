"
I show an ellipsized label (see `SpLabelPresenter>>#beEllipsized`): when the room my layout gives me is narrower than my text, I draw its beginning followed by ""..."".
"
Class {
	#name : 'SpEllipsizedLabelMorph',
	#superclass : 'LabelMorph',
	#traits : 'SpTEllipsizedString',
	#classTraits : 'SpTEllipsizedString classTrait',
	#category : 'Spec2-Adapters-Morphic-Support',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Support'
}

{ #category : 'private' }
SpEllipsizedLabelMorph >> emphasis [

	^ emphasis
]
