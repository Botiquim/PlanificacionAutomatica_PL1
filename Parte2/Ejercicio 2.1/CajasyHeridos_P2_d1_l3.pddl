(define (problem CajasyHeridos_P2_d1_l3)
(:domain CajasyHeridosSegundaParte)
(:objects
	dron1 - dron
	n0 n1 n2 n3 n4 - num
	deposito - sala
	sala1 - sala
	sala2 - sala
	sala3 - sala
	caja1 - caja
	caja2 - caja
	caja3 - caja
	comida - contenido
	medicina - contenido
	persona1 - persona
	persona2 - persona
	persona3 - persona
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
	(contenido-en-caja comida caja2)
	(caja-en-sala caja3 deposito)
	(contenido-en-caja medicina caja3)
	(persona-en-sala persona1 sala2)
	(persona-en-sala persona2 sala2)
	(persona-en-sala persona3 sala1)
)
(:goal (and
	(persona-con-contenido persona1 comida)
	(persona-con-contenido persona1 medicina)
	(persona-con-contenido persona2 comida)
))
)
