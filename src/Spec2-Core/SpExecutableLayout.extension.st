Extension { #name : 'SpExecutableLayout' }

{ #category : '*Spec2-Core' }
SpExecutableLayout class >> addDocumentSectionHierarchy: aBuilder [

	aBuilder newLine.
	aBuilder
		header: [ :builder | builder text: 'Hierarchy' ]
		withLevel: 2.
	SpDocumentHierarchyBuilder new
		fromClass: Object;
		builder: aBuilder;
		filter: [ :eachClass | eachClass package name beginsWith: 'Spec2-' ];
		buildFor: self
]
