Extension { #name : 'SpMenuButtonPresenter' }

{ #category : '*Spec2-Commander2' }
SpMenuButtonPresenter >> fillWith: anActionGroup [ 
	| menuPresenter |
	
	menuPresenter := self newMenu.
	SpActionMenuPresenterBuilder new
		menuPresenter: menuPresenter;
		visit: anActionGroup.
		
	self menu: menuPresenter
	
]
