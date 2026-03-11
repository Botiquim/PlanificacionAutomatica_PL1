(define (problem CajasyHeridos_P2_d1_l5)
(:domain CajasyHeridosSegundaParte)
(:objects
	dron1 - dron
	n0 n1 n2 n3 n4 - num
	deposito - sala
	sala1 - sala
	sala2 - sala
	sala3 - sala
	sala4 - sala
	sala5 - sala
	caja1 - caja
	caja2 - caja
	caja3 - caja
	caja4 - caja
	caja5 - caja
	comida - contenido
	medicina - contenido
	persona1 - persona
	persona2 - persona
	persona3 - persona
	persona4 - persona
	persona5 - persona
)
(:init
	(dron-en-sala dron1 deposito)
	(dron-libre dron1)
	(siguiente n0 n1)
	(siguiente n1 n2)
	(siguiente n2 n3)
	(siguiente n3 n4)
	(caja-en-sala caja1 deposito)
	(contenido-en-caja comida caja1)
	(caja-en-sala caja2 deposito)
	(contenido-en-caja medicina caja2)
	(caja-en-sala caja3 deposito)
	(contenido-en-caja medicina caja3)
	(caja-en-sala caja4 deposito)
	(contenido-en-caja medicina caja4)
	(caja-en-sala caja5 deposito)
	(contenido-en-caja medicina caja5)
	(persona-en-sala persona1 sala5)
	(persona-en-sala persona2 sala1)
	(persona-en-sala persona3 sala1)
	(persona-en-sala persona4 sala4)
	(persona-en-sala persona5 sala4)
)
(:goal (and
	(persona-con-contenido persona1 comida)
	(persona-con-contenido persona1 medicina)
	(persona-con-contenido persona2 medicina)
	(persona-con-contenido persona3 medicina)
	(persona-con-contenido persona5 medicina)
))
)
