Class {
	#name : 'SpMenuPresenterTest',
	#superclass : 'SpSmokeTest',
	#category : 'Spec2-Tests-Core-Widgets',
	#package : 'Spec2-Tests',
	#tag : 'Core-Widgets'
}

{ #category : 'accessing' }
SpMenuPresenterTest >> classToTest [
	^ SpMenuPresenter
]

{ #category : 'tests' }
SpMenuPresenterTest >> testFillWith [

	| menuCommandGroup  command menuItem menuGroup |
	command := CmCommand new
		name: 'Test';
		context: presenter;
		asSpecCommand.
	menuCommandGroup := (CmCommandGroup named: 'Menu') asSpecGroup
		beRoot;
		register: command;
		yourself.
	presenter fillWith: menuCommandGroup.
	self assert: presenter menuGroups size equals: 1.
	menuGroup := presenter menuGroups first.
	self assert: menuGroup menuItems size equals: 1.
	menuItem := menuGroup menuItems first.
	self assert: menuItem name equals: 'Test'
]

{ #category : 'tests' }
SpMenuPresenterTest >> testTraversePresentersDoIncludesGroupsItemsAndSubmenus [

	| submenu submenuGroup submenuItem group item presenters |
	submenu := SpMenuPresenter newApplication: presenter application.
	submenu addGroup: [ :aGroup |
		aGroup addItem: [ :anItem | anItem name: 'submenu item' ] ].
	presenter addGroup: [ :aGroup |
		aGroup addItem: [ :anItem |
			anItem
				name: 'item';
				subMenu: submenu ] ].
	group := presenter menuGroups first.
	item := group menuItems first.
	submenuGroup := submenu menuGroups first.
	submenuItem := submenuGroup menuItems first.
	presenters := presenter allPresenters.
	self assert: (presenters includes: group).
	self assert: (presenters includes: item).
	self assert: (presenters includes: submenuGroup).
	self assert: (presenters includes: submenuItem)
]

{ #category : 'tests' }
SpMenuPresenterTest >> testValue [ 

	self assert: presenter value equals: presenter
]
