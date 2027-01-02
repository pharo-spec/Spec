Class {
	#name : 'BaselineOfSpec2',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfSpec2',
	#package : 'BaselineOfSpec2'
}

{ #category : 'baseline' }
BaselineOfSpec2 >> baseline: spec [
	<baseline>
	
	spec for: #common do: [
		
		self specCore: spec.
		self specCoreCode: spec.
	
		"Projects of Pharo. Named without a repository, they come from the Pharo version"
		spec
			baseline: 'Athens' with: [ spec loads: #('Cairo-core') ];
			baseline: 'AthensMorphic' with: [ spec loads: #('Core') ];
			baseline: 'Fuel' with: [ spec loads: #('Core') ];
			baseline: 'HeuristicCompletion' with: [ spec loads: #('Core') ];
			baseline: 'MorphicWidgets' with: [ spec loads: #('default' 'Tool-Diff' 'Morphic-Testing-Support') ];
			baseline: 'Shout' with: [ spec loads: #('Core') ];
			baseline: 'StonExtensions' with: [ spec loads: #('Core') ];
			baseline: 'Traits' with: [ spec loads: #('core-traits') ].

		spec
			"Core"
			package: 'Spec2-Adapters-Morphic' with: [ spec requires: #('SpecCore' 'Athens' 'AthensMorphic' 'MorphicWidgets' 'StonExtensions' 'Traits') ];
			package: 'Spec2-Adapters-Morphic-ListView' with: [ spec requires: #('SpecCore' 'Spec2-Adapters-Morphic') ];
			package: 'Spec2-Code-Morphic' with: [ spec requires: #('SpecCoreCode' 'Spec2-Adapters-Morphic' 'HeuristicCompletion' 'Shout') ];
			package: 'Spec2-Code-Diff-Morphic' with: [ spec requires: #('SpecCoreCode' 'Spec2-Adapters-Morphic') ];
			package: 'Spec2-Morphic' with: [ spec requires: #('Spec2-Adapters-Morphic') ];
			"Tests"
			package: 'Spec2-Morphic-Examples' with: [ spec requires: #('Spec2-Morphic') ];
			package: 'Spec2-Backend-Tests' with: [ spec requires: #('SpecCore' 'Spec2-Adapters-Morphic' 'Shout') ];
			package: 'Spec2-Morphic-Backend-Tests' with: [ spec requires: #('Spec2-Adapters-Morphic' 'Spec2-Backend-Tests') ];
			package: 'Spec2-Adapters-Morphic-Tests' with: [ spec requires: #('Spec2-Backend-Tests' 'Fuel') ];
			package: 'Spec2-Morphic-Tests' with: [ spec requires: #('Spec2-Morphic' 'Spec2-Morphic-Examples' 'Spec2-Backend-Tests') ];
			package: 'Spec2-Code-Backend-Tests' with: [ spec requires: #('SpecCoreCode' 'Spec2-Backend-Tests') ];
			"alexandrie"
			package: 'Spec2-Alexandrie' with: [ spec requires: #('SpecCore') ];
			package: 'Spec2-Adapters-Morphic-Alexandrie' with: [ spec requires: #('Spec2-Alexandrie' 'Spec2-Adapters-Morphic') ];
			"others"
			package: 'Spec2-Microdown' with: [ spec requires: #('SpecCore' 'Spec2-Adapters-Morphic') ];
			package: 'Spec2-Transformations';
			
			"rules"
			package: 'Spec2-Rules' with: [ spec requires: #('SpecCore') ];
			package: 'Spec2-Rules-Tests' with: [ spec requires: #('Spec2-Rules') ] ].
	
	spec group: 'Core' with: #('SpecCore' 'Spec2-Microdown' 'Spec2-Morphic' 'Spec2-Adapters-Morphic' 'Spec2-Adapters-Morphic-ListView').
	spec group: 'Code' with: #('Core' 'SpecCoreCode' 'Spec2-Code-Morphic' 'Spec2-Code-Diff-Morphic').
	spec group: 'CodeTests' with: #('Code' 'Spec2-Code-Backend-Tests').
	spec group: 'Support' with: #('Core' 'Spec2-Morphic-Examples').
	spec group: 'Tests' with: #(
		'SpecCore'
		'Core' 
		'Spec2-Morphic-Tests' 
		'Spec2-Morphic-Backend-Tests' 
		'Spec2-Backend-Tests'
		'Spec2-Adapters-Morphic-Tests').
	spec group: 'Base' with: #(
		'SpecCore'
		'Core'
		'Support').
	
	spec group: 'Rules' with: #('Spec2-Rules' 'Spec2-Rules-Tests').
	 
	spec group: 'default' with: #('Base' 'Tests' 'Code' 'CodeTests').
]

{ #category : 'external projects' }
BaselineOfSpec2 >> defaultRepositoryURL [
		
	^ self class environment 
		at: #BaselineOfPharo
		ifPresent: [ :aClass | aClass specRepository ]
		ifAbsent: [ 'github://pharo-spec/Spec' ]
]

{ #category : 'accessing' }
BaselineOfSpec2 >> project [
	"Atomic loading is needed for Spec because we are moving classes of package and it breaks their subclasses. 
	
	Here is an explanation I wrote on Discord:
	
«The problem with Obsolete classes is that classes with subclasses were moved from Spec-Core to Spec-Deprecated80. 

When updating Spec it will first load Spec-Core. This will delete the class and its subclasses will be migrated to an obsolete superclass. 
Then Spec-Deprecated80 is loaded but it does not migrate the subclasses of the obsolete class to it. (Apparently there is an intern working on that Pablo told me).»

We need to use atomic loading only during update of existing Spec upgrade"

	^self class environment at: #SpPresenter 
		ifPresent: [
			super project
				loadType: #atomic;
				yourself ] 
		ifAbsent: [ 		
			super project
				loadType: #linear;
				yourself  ]

	 
]

{ #category : 'external projects' }
BaselineOfSpec2 >> specCore: spec [

	spec baseline: 'SpecCore' with: [
		spec
			repository: ((self packageRepositoryURLForSpec: spec) ifEmpty: [
						 self defaultRepositoryURL ]);
			loads: #( 'Base' 'Tests' ) ]
]

{ #category : 'external projects' }
BaselineOfSpec2 >> specCoreCode: spec [

	spec baseline: 'SpecCoreCode' with: [
		spec
			repository: ((self packageRepositoryURLForSpec: spec) ifEmpty: [
						 self defaultRepositoryURL ]);
			className: 'BaselineOfSpecCore';
			loads: #( 'Code' 'CodeTests' ) ]
]
