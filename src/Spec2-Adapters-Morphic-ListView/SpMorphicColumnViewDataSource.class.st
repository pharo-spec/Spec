Class {
	#name : 'SpMorphicColumnViewDataSource',
	#superclass : 'SpMorphicTableDataSource',
	#instVars : [
		'rowHeights'
	],
	#category : 'Spec2-Adapters-Morphic-ListView',
	#package : 'Spec2-Adapters-Morphic-ListView'
}

{ #category : 'accessing' }
SpMorphicColumnViewDataSource >> cellColumn: column row: rowIndex [
	| cell contentPresenter contentMorph element |

	cell := FTCellMorph new.
	element := self elementAt: rowIndex.

	contentPresenter := column setupAction value: self model.	
	column bindAction 
		value: contentPresenter
		value: element.
		
	contentMorph := contentPresenter build.
	contentMorph setProperty: #columnItemModel toValue: element.

	"register for height"
	rowHeights at: rowIndex put: contentMorph height.

	self setHeaderColumnLazyProperties: column.
		
	^ cell addMorphBack: contentMorph
]

{ #category : 'initialization' }
SpMorphicColumnViewDataSource >> initialize [

	super initialize.
	rowHeights := Dictionary new
]

{ #category : 'accessing' }
SpMorphicColumnViewDataSource >> rowHeight: index [

	^ rowHeights 
		at: index 
		ifAbsent: [ super rowHeight: index ]
]
