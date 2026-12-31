Extension { #name : 'SpDropListTableColumn' }

{ #category : '*Spec2-ListView' }
SpDropListTableColumn class >> example [

	^ SpEasyColumnViewPresenter new
		addColumn: (SpStringTableColumn title: 'Name' evaluated: #name);
		addColumn:
			((SpDropListTableColumn title: 'Value' evaluated: [ {true . false} ])
				width: 50;
				yourself);
		items: self class environment allClasses;
		beResizable;
		open
]
