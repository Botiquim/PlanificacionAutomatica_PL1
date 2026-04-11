(define (problem Problema_V22_d1_l4)
(:domain CajasyHeridosSegundaParteApartadoDos)
(:objects
	dron1 - dron
	t1 - transportador
	n0 n1 n2 n3 n4 - num
	deposito - sala
	sala1 - sala
	sala2 - sala
	sala3 - sala
	sala4 - sala
	caja1 - caja
	caja2 - caja
	caja3 - caja
	caja4 - caja
	comida - contenido
	medicina - contenido
	persona1 - persona
	persona2 - persona
	persona3 - persona
	persona4 - persona
)
(:init
	(= (total-cost) 0)
	(= (fly-cost deposito sala1) 104)
	(= (fly-cost deposito sala2) 223)
	(= (fly-cost deposito sala3) 31)
	(= (fly-cost deposito sala4) 158)
	(= (fly-cost sala1 deposito) 104)
	(= (fly-cost sala1 sala2) 140)
	(= (fly-cost sala1 sala3) 96)
	(= (fly-cost sala1 sala4) 132)
	(= (fly-cost sala2 deposito) 223)
	(= (fly-cost sala2 sala1) 140)
	(= (fly-cost sala2 sala3) 199)
	(= (fly-cost sala2 sala4) 113)
	(= (fly-cost sala3 deposito) 31)
	(= (fly-cost sala3 sala1) 96)
	(= (fly-cost sala3 sala2) 199)
	(= (fly-cost sala3 sala4) 128)
	(= (fly-cost sala4 deposito) 158)
	(= (fly-cost sala4 sala1) 132)
	(= (fly-cost sala4 sala2) 113)
	(= (fly-cost sala4 sala3) 128)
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
	(caja-en-sala caja4 deposito)
	(contenido-en-caja medicina caja4)
	(persona-en-sala persona1 sala1)
	(persona-en-sala persona2 sala2)
	(persona-en-sala persona3 sala2)
	(persona-en-sala persona4 sala2)
)
(:goal (and
	(persona-con-contenido persona1 medicina)
	(persona-con-contenido persona2 medicina)
	(persona-con-contenido persona3 medicina)
	(persona-con-contenido persona4 comida)
))
(:metric minimize (total-cost))
)
