Class {
	#name : 'SpCodeAdapterTest',
	#superclass : 'SpTextAdapterTest',
	#category : 'Spec2-Code-Backend-Tests',
	#package : 'Spec2-Code-Backend-Tests'
}

{ #category : 'tests' }
SpCodeAdapterTest >> assertInterval: anInterval isStyle: aSymbol [

	anInterval do: [ :index | self assert: (backendForTest colorOfText: self adapter at: index) equals: (backendForTest colorOfCodeStyle: aSymbol) ]
]

{ #category : 'accessing' }
SpCodeAdapterTest >> classToTest [

	^ SpCodePresenter
]

{ #category : 'accessing' }
SpCodeAdapterTest >> testRightClickShowsMenu [
	| menu |

	presenter 
		contextMenu: (menu := SpMockMenuPresenter new);
		overrideContextMenu: true.

	self deny: menu shown.
	self emulateRightClick.
	self assert: menu shown
]

{ #category : 'tests' }
SpCodeAdapterTest >> testTextWithStyle [

	presenter
		beForObject: Object;
		text: 'self asString.'.

	self assertInterval: (1 to: 4) isStyle: #self. "self"
	self assertInterval: (6 to: 13) isStyle: #selector. "asString"

	presenter text: '10 + 42.0'.
	self assertInterval: (1 to: 2) isStyle: #number. "10"
	self assertInterval: (4 to: 4) isStyle: #selector. "+"
	self assertInterval: (6 to: 9) isStyle: #number. "42.0"

	presenter beForBehavior: Object.
	presenter text: 'm1 ^ "test" 42'.
	self assertInterval: (1 to: 2) isStyle: #patternSelector. "m1"
	self assertInterval: (4 to: 4) isStyle: #return. "^"
	self assertInterval: (6 to: 11) isStyle: #comment. "test"
	self assertInterval: (13 to: 14) isStyle: #number "42"
]

{ #category : 'tests' }
SpCodeAdapterTest >> testWithSyntaxHighlight [
	presenter withSyntaxHighlight.
	self assert: self adapter hasSyntaxHighlightEnabled
]

{ #category : 'tests' }
SpCodeAdapterTest >> testWithoutSyntaxHighlight [
	presenter withoutSyntaxHighlight.
	self deny: self adapter hasSyntaxHighlightEnabled
]
