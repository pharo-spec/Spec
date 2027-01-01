Extension { #name : 'SpGeneratorListModel' }

{ #category : '*Spec2-ListView' }
SpGeneratorListModel class >> example [
	| items generator |

	items := ($a to: $z) asArray.
	generator := Generator on: [ :g | items do: [ :each | 
		each newLineTrace.
		g yield: each asUppercase ] ].

	SpEasyListViewPresenter new 
		model: (self new 
			generator: generator;
			yourself);
		open.

]
