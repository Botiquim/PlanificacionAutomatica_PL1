(define (problem CajasyHeridos_P2_d1_l8)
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
	sala6 - sala
	sala7 - sala
	sala8 - sala
	caja1 - caja
	caja2 - caja
	caja3 - caja
	caja4 - caja
	caja5 - caja
	caja6 - caja
	caja7 - caja
	caja8 - caja
	comida - contenido
	medicina - contenido
	persona1 - persona
	persona2 - persona
	persona3 - persona
	persona4 - persona
	persona5 - persona
	persona6 - persona
	persona7 - persona
	persona8 - persona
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
	(contenido-en-caja comida caja3)
	(caja-en-sala caja4 deposito)
	(contenido-en-caja medicina caja4)
	(caja-en-sala caja5 deposito)
	(contenido-en-caja medicina caja5)
	(caja-en-sala caja6 deposito)
	(contenido-en-caja medicina caja6)
	(caja-en-sala caja7 deposito)
	(contenido-en-caja medicina caja7)
	(caja-en-sala caja8 deposito)
	(contenido-en-caja medicina caja8)
	(persona-en-sala persona1 sala8)
	(persona-en-sala persona2 sala2)
	(persona-en-sala persona3 sala2)
	(persona-en-sala persona4 sala5)
	(persona-en-sala persona5 sala1)
	(persona-en-sala persona6 sala5)
	(persona-en-sala persona7 sala6)
	(persona-en-sala persona8 sala3)
)
(:goal (and
	(persona-con-contenido persona2 medicina)
	(persona-con-contenido persona3 medicina)
	(persona-con-contenido persona4 comida)
	(persona-con-contenido persona4 medicina)
	(persona-con-contenido persona5 comida)
	(persona-con-contenido persona6 medicina)
	(persona-con-contenido persona7 comida)
	(persona-con-contenido persona8 medicina)
))
)
