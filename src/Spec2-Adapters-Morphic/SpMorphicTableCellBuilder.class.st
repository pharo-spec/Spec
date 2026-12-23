"
I build cells for a MorphicTableAdapter.
"
Class {
	#name : 'SpMorphicTableCellBuilder',
	#superclass : 'SpMorphicTableColumnVisitor',
	#instVars : [
		'dataSource',
		'rowIndex',
		'cell'
	],
	#category : 'Spec2-Adapters-Morphic-Table',
	#package : 'Spec2-Adapters-Morphic',
	#tag : 'Table'
}

{ #category : 'instance creation' }
SpMorphicTableCellBuilder class >> on: aDataSource [

	^ self new dataSource: aDataSource
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addAlignmentColumn: aTableColumn item: item to: content [
	| block containerMorph alignment |

	(block := aTableColumn displayAlignment) ifNil: [ ^ content ].
		
	alignment := (block cull: item) asTextAlignment.
	containerMorph := Morph new 
		color: Color transparent;
		layoutPolicy: TableLayout new;
		hResizing: #spaceFill;
		vResizing: #spaceFill;
		borderWidth: 0;
		yourself.
		
	alignment = TextAlignment rightFlush ifTrue: [ 
			containerMorph listDirection: #rightToLeft ].
	alignment = TextAlignment leftFlush ifTrue: [ 
			containerMorph listDirection: #leftToRight ].

	alignment = TextAlignment centered 
		ifTrue: [ containerMorph addMorphBack: self newFillerMorph ].
	containerMorph addMorphBack: content asMorph asReadOnlyMorph.
	alignment = TextAlignment centered 
		ifTrue: [ containerMorph addMorphBack: self newFillerMorph ].
	
	^ containerMorph
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addBackgroundColorColumn: aTableColumn item: item toMorph: aMorph [

	aTableColumn displayBackgroundColor ifNotNil: [ :block |
		(block cull: item) ifNotNil: [ :aColor |
			aMorph color: aColor ]  ].
	
	^ aMorph
	
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addBoldColumn: aTableColumn item: item to: content [

	aTableColumn displayBold ifNotNil: [ :block |
		(block cull: item) ifTrue: [ 
			^ content asText addAttribute: TextEmphasis bold ] ].
	
	^ content
	
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addCell: anObject column: aTableColumn [
	| morph |

	anObject ifNil: [ ^ self ]. 
	
	morph := 	anObject asMorph asReadOnlyMorph.
	self 
		addCellMorph: morph 
		column: aTableColumn
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addCellColumn: aTableColumn [
	
	self 
		addCell: (aTableColumn readObject: self item) 
		column: aTableColumn
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addCellMorph: morph column: aTableColumn [

	aTableColumn isExpandable ifFalse: [
		aTableColumn width: (aTableColumn width 
			ifNotNil: [ :width | width max: morph width ]
			ifNil: [ morph width ]).
		cell hResizing: #shrinkWrap.
		morph 
			hResizing: #rigid;
			width: aTableColumn width ].
	
	cell addMorphBack: morph
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addColorColumn: aTableColumn item: item to: content [

	aTableColumn displayColor ifNotNil: [ :block |
		(block cull: item) ifNotNil: [ :aColor |
			^ content asText addAttribute: (TextColor color: aColor) ]  ].
	
	^ content
	
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addItalicColumn: aTableColumn item: item to: content [

	aTableColumn displayItalic ifNotNil: [ :block |
		(block cull: item) ifTrue: [ 
			^ content asText addAttribute: TextEmphasis italic ] ].
	
	^ content
	
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addStrikethrough: aTableColumn item: item to: content [

	aTableColumn displayStrikethrough ifNotNil: [ :block | (block cull: item) ifTrue: [ ^ content asText addAttribute: TextEmphasis struckOut ] ].

	^ content
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> addUnderlineColumn: aTableColumn item: item to: content [

	aTableColumn displayUnderline ifNotNil: [ :block |
		(block cull: item) ifTrue: [ 
			^ content asText addAttribute: TextEmphasis underlined ] ].
	
	^ content
	
]

{ #category : 'accessing' }
SpMorphicTableCellBuilder >> cell [
	^ cell
]

{ #category : 'accessing' }
SpMorphicTableCellBuilder >> cell: anObject [
	cell := anObject
]

{ #category : 'accessing' }
SpMorphicTableCellBuilder >> dataSource [
	^ dataSource
]

{ #category : 'accessing' }
SpMorphicTableCellBuilder >> dataSource: anObject [
	dataSource := anObject
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> ellipsizedMorphFor: content column: aTableColumn item: item [
	"The morph places its text itself (see #addAlignmentColumn:item:to:, which wraps a morph as wide as its text instead)."

	| morph |
	content ifNil: [ ^ nil ].

	morph := SpEllipsizedStringMorph new contents: content asStringOrText.
	aTableColumn displayAlignment ifNotNil: [ :block | morph alignment: (block cull: item) asTextAlignment ].
	^ morph
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> item [ 

	^ self dataSource elementAt: self rowIndex
]

{ #category : 'private' }
SpMorphicTableCellBuilder >> newFillerMorph [
	"This is used as a helper to center text when applying alignment=centered"
	
	^ Morph new
		color: Color transparent;
		hResizing: #spaceFill;
		vResizing: #spaceFill;
		yourself
]

{ #category : 'accessing' }
SpMorphicTableCellBuilder >> rowIndex [
	^ rowIndex
]

{ #category : 'accessing' }
SpMorphicTableCellBuilder >> rowIndex: anObject [
	rowIndex := anObject
]

{ #category : 'visiting' }
SpMorphicTableCellBuilder >> visitCheckboxColumn: aTableColumn [
	| presenter morph |
	
	presenter := SpCheckBoxPresenter new
		addStyle: 'compact';
		state: (aTableColumn readObject: self item);
		yourself.

	aTableColumn onActivation ifNotNil: [ :valuable | 
		presenter whenActivatedDo: [ valuable cull: self item ] ].
	aTableColumn onDeactivation ifNotNil: [ :valuable | 
		presenter whenDeactivatedDo: [ valuable cull: self item ] ].

	morph := presenter build.
	presenter adapter applyStyle: morph.

	self 
		addCellMorph: morph
		column: aTableColumn 
]

{ #category : 'visiting' }
SpMorphicTableCellBuilder >> visitCompositeColumn: aTableColumn [

	super visitCompositeColumn: aTableColumn.
	(aTableColumn isExpandable and: [ aTableColumn width isNotNil ]) 
		ifTrue: [ 
			cell hResizing: #rigid.
			cell width: aTableColumn width ]
]

{ #category : 'visiting' }
SpMorphicTableCellBuilder >> visitDropListColumn: aDropListTableColumn [

	| presenter morph |
	presenter := SpDropListPresenter new
		             addStyle: 'table';
		             items: (aDropListTableColumn readObject: self item);
		             yourself.
		
 	aDropListTableColumn shouldStartWithSelection 
		ifFalse: [ presenter startWithoutSelection ].
	aDropListTableColumn display ifNotNil: [ 
		presenter display: aDropListTableColumn display ].
	aDropListTableColumn selectedItemChangedAction ifNotNil: [ 
		presenter selection whenChangedDo: [ :selection | 
			aDropListTableColumn selectedItemChangedAction
				cull: self item
				cull: (selection ifNotNil: [ presenter selectedItem ]) ] ].

	morph := presenter build.
	presenter adapter applyStyle: morph.

	self addCellMorph: morph column: aDropListTableColumn.
]

{ #category : 'visiting' }
SpMorphicTableCellBuilder >> visitImageColumn: aTableColumn [
	| morph imageMorph image |
	
	image := aTableColumn readObject: self item.
	image ifNil: [ ^ self ].
	
	imageMorph := image asMorph.
	morph := 	Morph new 
		color: Color transparent;
		addMorphBack: imageMorph;
		extent: imageMorph extent;
		yourself.

	self 
		addCellMorph: morph 
		column: aTableColumn
]

{ #category : 'visiting' }
SpMorphicTableCellBuilder >> visitIndexColumn: aTableColumn [

	self 
		addCell: self rowIndex 
		column: aTableColumn
]

{ #category : 'visiting' }
SpMorphicTableCellBuilder >> visitLinkColumn: aTableColumn [

	| presenter morph |
	presenter := SpLinkPresenter new
		             addStyle: 'table';
		             label: (aTableColumn readObject: self item);
		             yourself.

	aTableColumn url ifNotNil: [ 
		presenter url: (aTableColumn url value: self item) ].
	aTableColumn action ifNotNil: [ 
		presenter action: [ aTableColumn action value: self item ] ].

	morph := presenter build.
	presenter adapter applyStyle: morph.

	self addCellMorph: morph column: aTableColumn
]

{ #category : 'visiting' }
SpMorphicTableCellBuilder >> visitStringColumn: aTableColumn [
	| content item |
	
	item := self item.

	content := aTableColumn readObject: item.
	"add properties"
	content := self addColorColumn: aTableColumn item: item to: content.
	content := self addItalicColumn: aTableColumn item: item to: content.
	content := self addBoldColumn: aTableColumn item: item to: content.
	content := self addUnderlineColumn: aTableColumn item: item to: content.
	content := self addStrikethrough: aTableColumn item: item to: content.

	aTableColumn isEditable
		ifTrue: [ self visitStringColumnEditable: aTableColumn on: content ]
		ifFalse: [ "add cell"
			"I need to calculate here alignement because I will wrap the content 
			 into a container morph, so it needs to be the last one before applying"
			content := (aTableColumn isEllipsized and: [ content isMorph not ])
				ifTrue: [
					cell layoutPolicy: SpMorphicTableCellLayout new.
					self ellipsizedMorphFor: content column: aTableColumn item: item ]
				ifFalse: [ self addAlignmentColumn: aTableColumn item: item to: content ].
			self addCell: content column: aTableColumn.
			"add background (this is a special case of properties, 
			 since background needs to be applied to the cell and not to the text)"
			self addBackgroundColorColumn: aTableColumn item: item toMorph: cell ]
]

{ #category : 'visiting' }
SpMorphicTableCellBuilder >> visitStringColumnEditable: aTableColumn on: content [
	| presenter morph |

	presenter := self dataSource model newTextInput
		addStyle: 'compact';
  		text: content;
		yourself.

	aTableColumn acceptAction ifNotNil: [ :valuable |
		presenter whenSubmitDo: [ :aString |
			valuable cull: self item cull: aString ] ].

		aTableColumn textChanged ifNotNil: [ :valuable |
		presenter whenTextChangedDo: [ :aString |
			valuable cull: self item cull: aString ] ].
	"add cell"
	morph := presenter build.
	presenter adapter applyStyle.
	self addCellMorph: morph column: aTableColumn
]
