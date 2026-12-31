Extension { #name : 'SpNotificationCenter' }

{ #category : '*Spec2-Dialogs' }
SpNotificationCenter >> updateIfNecessary [

	| notifs |
	notifs := self application windows select: [ :each | each presenter class = SpNotificationCenterPresenter ].
	notifs do: [ :each | each presenter updatePresenter ]
]
