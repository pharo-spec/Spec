"
I test SpActionGroup: its identity, which comes from its name unless it is given one.
"
Class {
	#name : 'SpActionGroupTest',
	#superclass : 'TestCase',
	#category : 'Spec2-Commander2-Tests',
	#package : 'Spec2-Commander2-Tests'
}

{ #category : 'tests' }
SpActionGroupTest >> testDynamicGroupIdComesFromTheName [

	self
		assert: (SpDynamicActionGroup new
			 name: 'Recent files';
			 yourself) id
		equals: 'recentFiles'
]

{ #category : 'tests' }
SpActionGroupTest >> testGroupsNamedAlikeAreEqual [

	| group other |
	group := SpActionGroup new
		         name: 'Edit';
		         yourself.
	other := SpActionGroup new
		         name: 'Edit';
		         yourself.

	self assert: group equals: other.
	self assert: group hash equals: other hash
]

{ #category : 'tests' }
SpActionGroupTest >> testIdComesFromTheName [

	self
		assert: (SpActionGroup new
			 name: 'Edit selection';
			 yourself) id
		equals: 'editSelection'
]

{ #category : 'tests' }
SpActionGroupTest >> testIdGivenIsKept [

	self
		assert: (SpActionGroup new
			 id: #edit;
			 name: 'Edit selection';
			 yourself) id
		equals: #edit
]
