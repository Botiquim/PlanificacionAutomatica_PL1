(define (problem Problema_V22_d1_l6)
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
	sala6 - sala
	caja1 - caja
	caja2 - caja
	caja3 - caja
	caja4 - caja
	caja5 - caja
	caja6 - caja
	comida - contenido
	medicina - contenido
	persona1 - persona
	persona2 - persona
	persona3 - persona
	persona4 - persona
	persona5 - persona
	persona6 - persona
)
(:init
	(= (total-cost) 0)
	(= (fly-cost deposito sala1) 115)
	(= (fly-cost deposito sala2) 64)
	(= (fly-cost deposito sala3) 109)
	(= (fly-cost deposito sala4) 218)
	(= (fly-cost deposito sala5) 62)
	(= (fly-cost deposito sala6) 195)
	(= (fly-cost sala1 deposito) 115)
	(= (fly-cost sala1 sala2) 56)
	(= (fly-cost sala1 sala3) 83)
	(= (fly-cost sala1 sala4) 144)
	(= (fly-cost sala1 sala5) 107)
	(= (fly-cost sala1 sala6) 106)
	(= (fly-cost sala2 deposito) 64)
	(= (fly-cost sala2 sala1) 56)
	(= (fly-cost sala2 sala3) 61)
	(= (fly-cost sala2 sala4) 161)
	(= (fly-cost sala2 sala5) 56)
	(= (fly-cost sala2 sala6) 133)
	(= (fly-cost sala3 deposito) 109)
	(= (fly-cost sala3 sala1) 83)
	(= (fly-cost sala3 sala2) 61)
	(= (fly-cost sala3 sala4) 112)
	(= (fly-cost sala3 sala5) 59)
	(= (fly-cost sala3 sala6) 96)
	(= (fly-cost sala4 deposito) 218)
	(= (fly-cost sala4 sala1) 144)
	(= (fly-cost sala4 sala2) 161)
	(= (fly-cost sala4 sala3) 112)
	(= (fly-cost sala4 sala5) 169)
	(= (fly-cost sala4 sala6) 43)
	(= (fly-cost sala5 deposito) 62)
	(= (fly-cost sala5 sala1) 107)
	(= (fly-cost sala5 sala2) 56)
	(= (fly-cost sala5 sala3) 59)
	(= (fly-cost sala5 sala4) 169)
	(= (fly-cost sala5 sala6) 154)
	(= (fly-cost sala6 deposito) 195)
	(= (fly-cost sala6 sala1) 106)
	(= (fly-cost sala6 sala2) 133)
	(= (fly-cost sala6 sala3) 96)
	(= (fly-cost sala6 sala4) 43)
	(= (fly-cost sala6 sala5) 154)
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
	(contenido-en-caja comida caja4)
	(caja-en-sala caja5 deposito)
	(contenido-en-caja medicina caja5)
	(caja-en-sala caja6 deposito)
	(contenido-en-caja medicina caja6)
	(persona-en-sala persona1 sala5)
	(persona-en-sala persona2 sala5)
	(persona-en-sala persona3 sala1)
	(persona-en-sala persona4 sala2)
	(persona-en-sala persona5 sala6)
	(persona-en-sala persona6 sala5)
)
(:goal (and
	(persona-con-contenido persona2 comida)
	(persona-con-contenido persona3 comida)
	(persona-con-contenido persona3 medicina)
	(persona-con-contenido persona4 comida)
	(persona-con-contenido persona6 comida)
	(persona-con-contenido persona6 medicina)
))
(:metric minimize (total-cost))
)
