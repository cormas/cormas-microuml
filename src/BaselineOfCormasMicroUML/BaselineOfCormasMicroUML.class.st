Class {
	#name : 'BaselineOfCormasMicroUML',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfCormasMicroUML',
	#package : 'BaselineOfCormasMicroUML'
}

{ #category : 'baselines' }
BaselineOfCormasMicroUML >> baseline: spec [

	<baseline>
	spec for: #common do: [
		"Dependencies"
		self loadMicroUML: spec.

		"Packages"
		spec
			package: 'Cormas-UML' with: [ spec requires: #(MicroUML) ] ]
]

{ #category : 'as yet unclassified' }
BaselineOfCormasMicroUML >> loadMicroUML: spec [

	spec 
		baseline: 'MicroUML' 
		with: [ spec repository: 'github://olekscode/MicroUML:main' ]
]
