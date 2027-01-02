"Adding this to pass a release test that does not has sense to run here"
(FileLocator imageDirectory / 'pharo.version') writeStreamDo: [ :stream | 
	stream << (SystemVersion current major asString,  SystemVersion current minor asString) ].

"The text decorators moved from NewTools to Spec. The image of the CI still has the old package, and it is empty after loading Spec. Remove this step once the Pharo image has the new NewTools."
PackageOrganizer default packageNamed: 'NewTools-SpTextPresenterDecorators' ifPresent: [ :package | 
	package isEmpty ifTrue: [ package removeFromSystem ] ]
