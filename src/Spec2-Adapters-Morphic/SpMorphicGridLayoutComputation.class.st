"
I'm a computation to apply to a morph with GridLayout policy. 
Computation happens easily: 

- Computates number of columns and row
- Computates widths and heights (taking into account different element contraints)

check computeMorphs:bounds: to have a better idea :)
"
Class {
	#name : 'SpMorphicGridLayoutComputation',
	#superclass : 'LayoutPolicy',
	#instVars : [
		'morphs',
		'numRows',
		'numColumns',
		'rowHeights',
		'columnWidths',
		'rowPositions',
		'columnPositions',
		'cellExtents',
		'bounds',
		'layout'
	],
	#category : 'Spec2-Adapters-Morphic-Layout',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Layout'
}

{ #category : 'instance creation' }
SpMorphicGridLayoutComputation class >> layout: aLayout [

	^ self basicNew 
		initializeLayout: aLayout;
		yourself 
]

{ #category : 'instance creation' }
SpMorphicGridLayoutComputation class >> new [

	self error: 'Use #morphs:bounds:'
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> allGridConstraints [

	^ morphs collect: [ :each | 
		each 
			valueOfProperty: #gridConstraints
			ifAbsent: [ self error: 'Constraints not defined for ', each asString ] ]
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> availableHeight [
	"Answer the height that the rows can take: the spacing between them is not for them."

	^ bounds height - (self layout rowSpacing * (numRows - 1))
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> availableWidth [
	"Answer the width that the columns can take: the spacing between them is not for them."

	^ bounds width - (self layout columnSpacing * (numColumns - 1))
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> baseColumnWidth [

	^ (self availableWidth / numColumns) asInteger
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> baseRowHeight [

	^ (self availableHeight / numRows) asInteger
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> calculateColumnWidths [

	^ layout isColumnHomogeneous
		  ifTrue: [ self calculateHomogeneousColumnWidths ]
		  ifFalse: [ self calculateNotHomogeneousColumnWidths ]
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> calculateHomogeneousColumnWidths [
	"Columns are homogeneous. 
	 - width will be the available width/numColumns UNLESS there is a column with a min width bigger 
	   than that number.
	 - if min width > available width/numColumns, then all columns become width = min width (to 
		make them homogeneous)"

	| columnWidth |
	columnWidth := 0.
	morphs do: [ :each | columnWidth := columnWidth max: (self minWidthOf: each) ].

	^ Array new: numColumns withAll: (self baseColumnWidth max: columnWidth)
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> calculateHomogeneousRowHeights [
	"Rows are homogeneous. 
	 - height will be the available height/numRows UNLESS there is a row with a min height bigger 
	   than that number
	 - if min height > available height/numRows, then all rows become height = min height (to 
		make them homogeneous)"

	| rowHeight |
	rowHeight := 0.
	morphs do: [ :each | rowHeight := rowHeight max: (self minHeightOf: each) ].

	^ Array new: numRows withAll: (self baseRowHeight max: rowHeight)
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> calculateNotHomogeneousColumnWidths [
	"Column widths are 
	 - the max width of cells of that column. EXCEPT if
	 - the column is expandable, in which case, they will receive the remaining width 
	   after assigning the others (a minimum if there is no remaining place)"

	| newColumnWidths expandables |
	newColumnWidths := Array new: numColumns withAll: 0.

	"Assign non expandable values, 
	 skip spanned columns (otherwise column will take an spanned width)"
	morphs select: [ :each | (each valueOfProperty: #gridConstraints) columnSpan = 1 ] thenDo: [ :each |
		| column |
		column := (each valueOfProperty: #gridConstraints) column.
		(self isColumnExpandable: column) ifFalse: [ newColumnWidths at: column put: ((newColumnWidths at: column) max: (self widthOf: each)) ] ].

	"now I count the zeroes, if there are remaining means we need to assign the remaining 
	 width (divided between the remaining)"
	expandables := newColumnWidths count: [ :each | each isZero ].
	expandables > 0 ifTrue: [
		| width accumulatedWidth |
		accumulatedWidth := (newColumnWidths reject: [ :each | each isZero ]) ifNotEmpty: [ :nonZeroWidths | nonZeroWidths sum ] ifEmpty: [ 0 ].
		width := (self availableWidth - accumulatedWidth max: 0) // expandables.
		newColumnWidths := newColumnWidths collect: [ :each | each = 0 ifTrue: [ width ] ifFalse: [ each ] ] ].

	^ newColumnWidths
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> calculateNotHomogeneousRowHeights [
	"Row heights are 
	 - the max height of cells of that row. EXCEPT if
	 - the row is expandable, in which case, they will share the remaining height 
	   after assigning the others (never less than the min height of its cells)"

	| newRowHeights expandableRows |
	newRowHeights := Array new: numRows withAll: 0.
	expandableRows := self expandableRows.
	"skip spanned rows (otherwise row will take an spanned row)"
	morphs select: [ :each | (each valueOfProperty: #gridConstraints) rowSpan = 1 ] thenDo: [ :each |
		| row height |
		row := (each valueOfProperty: #gridConstraints) row.
		height := (expandableRows includes: row) ifTrue: [ self minExpandedHeightOf: each ] ifFalse: [ self heightOf: each ].
		newRowHeights at: row put: ((newRowHeights at: row) max: height) ].

	self expandRows: expandableRows in: newRowHeights.
	^ newRowHeights
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> calculateRowHeights [

	^ layout isRowHomogeneous
		  ifTrue: [ self calculateHomogeneousRowHeights ]
		  ifFalse: [ self calculateNotHomogeneousRowHeights ]
]

{ #category : 'accessing' }
SpMorphicGridLayoutComputation >> cellExtentAt: aPoint [

	^ self cellExtents at: aPoint
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> cellExtents [

	^ cellExtents
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> columnPositions [

	^ columnPositions
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> columnWidths [

	^ columnWidths
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> computeCellExtents [
	"Calculate cell extents. A widget that spans several cells also takes the spacing between them."

	cellExtents := SmallDictionary new.
	self allGridConstraints do: [ :constraint |
		| width height |
		width := (columnWidths copyFrom: constraint column to: constraint column + constraint columnSpan - 1) sum + (self layout columnSpacing * (constraint columnSpan - 1)).
		height := (rowHeights copyFrom: constraint row to: constraint row + constraint rowSpan - 1) sum + (self layout rowSpacing * (constraint rowSpan - 1)).
		cellExtents at: constraint position put: width @ height ]
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> computeColumnPositions [
	"Calculate columns positions"
	
	columnPositions := Array new: numColumns.
	columnPositions at: 1 put: 0.
	2 to: numColumns do: [ :index |
		columnPositions 
			at: index 
			put: (columnPositions at: index - 1) + (columnWidths at: index - 1) + self layout columnSpacing ]
]

{ #category : 'computation' }
SpMorphicGridLayoutComputation >> computeMorphs: anArray bounds: aRect [

	morphs := anArray.
	bounds := aRect.

	self
		computeNumberOfRowsAndColumns;
		computeWidgetSizes;
		computeRowPositions;
		computeColumnPositions;
		computeCellExtents
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> computeNumberOfRowsAndColumns [
	
	numRows := 0.
	numColumns := 0.
	self allGridConstraints do: [ :each |
		numRows := numRows max: (each row + each rowSpan - 1).
		numColumns := numColumns max: (each column + each columnSpan - 1) ]
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> computeRowPositions [
	"Calculate row positions"

	rowPositions := Array new: numRows.	
	rowPositions at: 1 put: 0.
	2 to: numRows do: [ :index | 
		rowPositions 
			at: index 
			put: (rowPositions at: index - 1) + (rowHeights at: index - 1) + self layout rowSpacing ]
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> computeWidgetSizes [
	"Collect actual widget sizes"

	rowHeights := self calculateRowHeights.
	columnWidths := self calculateColumnWidths
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> expandRows: expandableRows in: newRowHeights [
	"Divide the height that the other rows and the spacing leave between the expandable rows. The rows with the greatest min height come first, because the others share what they leave."

	| remainingHeight |
	remainingHeight := self availableHeight - (((1 to: numRows) copyWithoutAll: expandableRows) sumNumbers: [ :row | newRowHeights at: row ]).
	(expandableRows sorted: [ :row | newRowHeights at: row ] descending) withIndexDo: [ :row :index |
		| height |
		height := (newRowHeights at: row) max: remainingHeight // (expandableRows size - index + 1).
		newRowHeights at: row put: height.
		remainingHeight := remainingHeight - height ]
]

{ #category : 'private - computation' }
SpMorphicGridLayoutComputation >> expandableRows [
	"Answer the rows that share the remaining height. A grid that takes the height of its cells, such as a non expanded grid in a vertical box layout, has no remaining height."

	morphs first owner vResizing = #shrinkWrap ifTrue: [ ^ #(  ) ].
	^ (1 to: numRows) select: [ :row | self isRowExpandable: row ]
]

{ #category : 'accessing' }
SpMorphicGridLayoutComputation >> extent [
	"Answer the extent taken by the cells, spacing between them included (without the border)"

	^ self columnPositions last + self columnWidths last @ (self rowPositions last + self rowHeights last)
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> geometryPropertyOf: aMorph [ 
		
	^ (self styleOf: aMorph) mergedProperties
		detect: [ :each | each class = SpGeometryStyle ]
		ifNone: [ nil ]
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> heightOf: aMorph [
	"Answer the height of the style of aMorph, or its own height without one. A morph fitting its height to its contents, such as a wrapping label, can need more than the height of its style."

	| measured height |
	measured := self measuredMorphOf: aMorph.
	height := (self geometryPropertyOf: aMorph) ifNotNil: [ :geometry | geometry height ].
	(height isNil or: [ height = 0 ]) ifTrue: [ ^ measured height ].

	^ measured fitsHeightToContents ifTrue: [ height max: measured height ] ifFalse: [ height ]
]

{ #category : 'initialization' }
SpMorphicGridLayoutComputation >> initializeLayout: aLayout [

	self initialize.
	layout := aLayout
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> isColumnExpandable: colNumber [

	^ (layout columnConstraintsAt: colNumber)
		ifNotNil: [ :c | c isExpand ]
		ifNil: [ false ]
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> isRowExpandable: rowNumber [

	^ (layout rowConstraintsAt: rowNumber)
		  ifNotNil: [ :c | c isExpand ]
		  ifNil: [ false ]
]

{ #category : 'accessing' }
SpMorphicGridLayoutComputation >> layout [

	^ layout
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> measuredMorphOf: aMorph [

	^ ((aMorph hasProperty: #gridAlignmentWrapper) and: [ aMorph hasSubmorphs ])
		ifTrue: [ aMorph firstSubmorph ]
		ifFalse: [ aMorph ]
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> minExpandedHeightOf: aMorph [
	"Answer the height that aMorph needs in an expandable row. A morph fitting its height to its contents, such as a wrapping label, needs all of it."

	| measured |
	measured := self measuredMorphOf: aMorph.
	^ measured fitsHeightToContents ifTrue: [ measured height ] ifFalse: [ self minHeightOf: measured ]
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> minHeightOf: aMorph [ 
	| minHeight |

	minHeight := (self geometryPropertyOf: aMorph) ifNotNil: [ :geometry | geometry minHeight ]. 
	^ minHeight ifNil: [ 0 ]
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> minWidthOf: aMorph [ 
	| minWidth |

	minWidth := (self geometryPropertyOf: aMorph) ifNotNil: [ :geometry | geometry minWidth ]. 
	^ minWidth ifNil: [ 0 ]
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> numColumns [

	^ numColumns
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> numRows [

	^ numRows
]

{ #category : 'accessing' }
SpMorphicGridLayoutComputation >> positionAt: aPoint [

	^ (self columnPositions at: aPoint x) @ (self rowPositions at: aPoint y) 
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> rowHeights [

	^ rowHeights
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> rowPositions [

	^ rowPositions
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> styleOf: aMorph [ 

	^ aMorph 
		valueOfProperty: #style
		ifAbsent: [ SpMorphStyle newStyles: #() ]
]

{ #category : 'private' }
SpMorphicGridLayoutComputation >> widthOf: aMorph [

	| measured width |
	measured := self measuredMorphOf: aMorph.
	width := (self geometryPropertyOf: aMorph) ifNotNil: [ :geometry | geometry width ].
	(width isNil or: [ width = 0 ]) ifFalse: [ ^ width ].
	^ (aMorph hasProperty: #gridAlignmentWrapper)
		ifTrue: [ measured minExtent x max: 1 ]
		ifFalse: [ measured width ]
]
