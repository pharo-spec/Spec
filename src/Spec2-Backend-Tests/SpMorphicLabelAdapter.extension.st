Extension { #name : 'SpMorphicLabelAdapter' }

{ #category : '*Spec2-Backend-Tests' }
SpMorphicLabelAdapter >> clicked [
	"Emulate a click of the user. The hand is a new one, to leave alone the one of the world."

	| hand |
	hand := HandMorph new.
	#( mouseDown mouseUp ) do: [ :type |
		widget processEvent: (MouseButtonEvent new
			 setType: type
			 position: widget center
			 which: MouseButtonEvent redButton
			 buttons: MouseButtonEvent redButton
			 hand: hand
			 stamp: nil) ]
]
