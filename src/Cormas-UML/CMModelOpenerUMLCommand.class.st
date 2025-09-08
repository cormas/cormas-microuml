Class {
	#name : 'CMModelOpenerUMLCommand',
	#superclass : 'CMModelOpenerCommand',
	#category : 'Cormas-UML',
	#package : 'Cormas-UML'
}

{ #category : 'action' }
CMModelOpenerUMLCommand >> action [

	| package classes generator |
	
	package := owner cormasModelClass package.
	classes := package definedClasses reject: [ :each | each microUmlIgnore ].
	
	generator := MicroUMLGenerator new.
	classes do: [ :each | generator generateClass: each ].
	
	(MicroUMLEditor withDiagram: generator diagram) open
]

{ #category : 'accessing' }
CMModelOpenerUMLCommand >> icon [

	^ self iconNamed: #changeUpdate
]

{ #category : 'accessing' }
CMModelOpenerUMLCommand >> name [

	^ 'UML Editor'
]
