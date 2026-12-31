Extension { #name : 'SpImageTableColumn' }

{ #category : '*Spec2-ListView' }
SpImageTableColumn class >> example [

	SpEasyColumnViewPresenter new
		addColumn:
			((SpImageTableColumn 
				title: 'Icon' 
				evaluated: [ :aClass | self iconNamed: aClass systemIconName ])
				width: 50;
				yourself);
		addColumn: (SpStringTableColumn title: 'Name' evaluated: #name);
		items: self class environment allClasses;
		beResizable;
		open
]
