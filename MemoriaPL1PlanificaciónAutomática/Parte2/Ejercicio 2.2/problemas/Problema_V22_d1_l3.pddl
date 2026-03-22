(define (problem Problema_V22_d1_l3)
(:domain CajasyHeridosSegundaParteApartadoDos)
(:objects
	dron1 - dron
	t1 - transportador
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
	(= (total-cost) 0)
	(= (fly-cost deposito sala1) 73)
	(= (fly-cost deposito sala2) 194)
	(= (fly-cost deposito sala3) 91)
	(= (fly-cost sala1 deposito) 73)
	(= (fly-cost sala1 sala2) 158)
	(= (fly-cost sala1 sala3) 70)
	(= (fly-cost sala2 deposito) 194)
	(= (fly-cost sala2 sala1) 158)
	(= (fly-cost sala2 sala3) 103)
	(= (fly-cost sala3 deposito) 91)
	(= (fly-cost sala3 sala1) 70)
	(= (fly-cost sala3 sala2) 103)
	(dron-en-sala dron1 deposito)
	(dron-libre dron1)
	(transportador-en-sala t1 deposito)
	(cajas-en-transportador t1 n0)
	(siguiente n0 n1) (siguiente n1 n2) (siguiente n2 n3) (siguiente n3 n4)
	(caja-en-sala caja1 deposito)
	(contenido-en-caja comida caja1)
	(caja-en-sala caja2 deposito)
	(contenido-en-caja medicina caja2)
	(caja-en-sala caja3 deposito)
	(contenido-en-caja medicina caja3)
	(persona-en-sala persona1 sala3)
	(persona-en-sala persona2 sala3)
	(persona-en-sala persona3 sala2)
)
(:goal (and
	(persona-con-contenido persona1 comida)
	(persona-con-contenido persona2 medicina)
	(persona-con-contenido persona3 medicina)
))
(:metric minimize (total-cost))
)
