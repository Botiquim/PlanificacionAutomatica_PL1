(define (problem Problema_V22_d1_l5)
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
	(= (total-cost) 0)
	(= (fly-cost deposito sala1) 180)
	(= (fly-cost deposito sala2) 208)
	(= (fly-cost deposito sala3) 160)
	(= (fly-cost deposito sala4) 184)
	(= (fly-cost deposito sala5) 194)
	(= (fly-cost sala1 deposito) 180)
	(= (fly-cost sala1 sala2) 94)
	(= (fly-cost sala1 sala3) 75)
	(= (fly-cost sala1 sala4) 49)
	(= (fly-cost sala1 sala5) 117)
	(= (fly-cost sala2 deposito) 208)
	(= (fly-cost sala2 sala1) 94)
	(= (fly-cost sala2 sala3) 164)
	(= (fly-cost sala2 sala4) 142)
	(= (fly-cost sala2 sala5) 37)
	(= (fly-cost sala3 deposito) 160)
	(= (fly-cost sala3 sala1) 75)
	(= (fly-cost sala3 sala2) 164)
	(= (fly-cost sala3 sala4) 37)
	(= (fly-cost sala3 sala5) 181)
	(= (fly-cost sala4 deposito) 184)
	(= (fly-cost sala4 sala1) 49)
	(= (fly-cost sala4 sala2) 142)
	(= (fly-cost sala4 sala3) 37)
	(= (fly-cost sala4 sala5) 164)
	(= (fly-cost sala5 deposito) 194)
	(= (fly-cost sala5 sala1) 117)
	(= (fly-cost sala5 sala2) 37)
	(= (fly-cost sala5 sala3) 181)
	(= (fly-cost sala5 sala4) 164)
	(dron-en-sala dron1 deposito)
	(dron-libre dron1)
	(transportador-en-sala t1 deposito)
	(cajas-en-transportador t1 n0)
	(siguiente n0 n1) (siguiente n1 n2) (siguiente n2 n3) (siguiente n3 n4)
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
	(persona-en-sala persona1 sala2)
	(persona-en-sala persona2 sala4)
	(persona-en-sala persona3 sala5)
	(persona-en-sala persona4 sala3)
	(persona-en-sala persona5 sala1)
)
(:goal (and
	(persona-con-contenido persona1 comida)
	(persona-con-contenido persona1 medicina)
	(persona-con-contenido persona2 comida)
	(persona-con-contenido persona3 medicina)
	(persona-con-contenido persona5 comida)
))
(:metric minimize (total-cost))
)
