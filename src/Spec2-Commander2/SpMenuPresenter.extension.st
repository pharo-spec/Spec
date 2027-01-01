Extension { #name : 'SpMenuPresenter' }

{ #category : '*Spec2-Commander2' }
SpMenuPresenter >> fillWith: anActionGroup [
	"fills this menu with the actions comming from the action group"

	groups removeAll.
	SpActionMenuPresenterBuilder new
		menuPresenter: self;
		visit: anActionGroup
]

{ #category : '*Spec2-Commander2' }
SpMenuPresenter >> presenterBuilderClass [

	^ SpActionMenuPresenterBuilder
]
