(define (problem Problema_V22_d1_l7)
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
	sala7 - sala
	caja1 - caja
	caja2 - caja
	caja3 - caja
	caja4 - caja
	caja5 - caja
	caja6 - caja
	caja7 - caja
	comida - contenido
	medicina - contenido
	persona1 - persona
	persona2 - persona
	persona3 - persona
	persona4 - persona
	persona5 - persona
	persona6 - persona
	persona7 - persona
)
(:init
	(= (total-cost) 0)
	(= (fly-cost deposito sala1) 180)
	(= (fly-cost deposito sala2) 264)
	(= (fly-cost deposito sala3) 162)
	(= (fly-cost deposito sala4) 219)
	(= (fly-cost deposito sala5) 221)
	(= (fly-cost deposito sala6) 219)
	(= (fly-cost deposito sala7) 59)
	(= (fly-cost sala1 deposito) 180)
	(= (fly-cost sala1 sala2) 120)
	(= (fly-cost sala1 sala3) 193)
	(= (fly-cost sala1 sala4) 127)
	(= (fly-cost sala1 sala5) 59)
	(= (fly-cost sala1 sala6) 132)
	(= (fly-cost sala1 sala7) 131)
	(= (fly-cost sala2 deposito) 264)
	(= (fly-cost sala2 sala1) 120)
	(= (fly-cost sala2 sala3) 191)
	(= (fly-cost sala2 sala4) 71)
	(= (fly-cost sala2 sala5) 62)
	(= (fly-cost sala2 sala6) 76)
	(= (fly-cost sala2 sala7) 205)
	(= (fly-cost sala3 deposito) 162)
	(= (fly-cost sala3 sala1) 193)
	(= (fly-cost sala3 sala2) 191)
	(= (fly-cost sala3 sala4) 122)
	(= (fly-cost sala3 sala5) 188)
	(= (fly-cost sala3 sala6) 118)
	(= (fly-cost sala3 sala7) 123)
	(= (fly-cost sala4 deposito) 219)
	(= (fly-cost sala4 sala1) 127)
	(= (fly-cost sala4 sala2) 71)
	(= (fly-cost sala4 sala3) 122)
	(= (fly-cost sala4 sala5) 89)
	(= (fly-cost sala4 sala6) 7)
	(= (fly-cost sala4 sala7) 160)
	(= (fly-cost sala5 deposito) 221)
	(= (fly-cost sala5 sala1) 59)
	(= (fly-cost sala5 sala2) 62)
	(= (fly-cost sala5 sala3) 188)
	(= (fly-cost sala5 sala4) 89)
	(= (fly-cost sala5 sala6) 95)
	(= (fly-cost sala5 sala7) 165)
	(= (fly-cost sala6 deposito) 219)
	(= (fly-cost sala6 sala1) 132)
	(= (fly-cost sala6 sala2) 76)
	(= (fly-cost sala6 sala3) 118)
	(= (fly-cost sala6 sala4) 7)
	(= (fly-cost sala6 sala5) 95)
	(= (fly-cost sala6 sala7) 161)
	(= (fly-cost sala7 deposito) 59)
	(= (fly-cost sala7 sala1) 131)
	(= (fly-cost sala7 sala2) 205)
	(= (fly-cost sala7 sala3) 123)
	(= (fly-cost sala7 sala4) 160)
	(= (fly-cost sala7 sala5) 165)
	(= (fly-cost sala7 sala6) 161)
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
	(caja-en-sala caja5 deposito)
	(contenido-en-caja medicina caja5)
	(caja-en-sala caja6 deposito)
	(contenido-en-caja medicina caja6)
	(caja-en-sala caja7 deposito)
	(contenido-en-caja medicina caja7)
	(persona-en-sala persona1 sala5)
	(persona-en-sala persona2 sala7)
	(persona-en-sala persona3 sala3)
	(persona-en-sala persona4 sala1)
	(persona-en-sala persona5 sala4)
	(persona-en-sala persona6 sala4)
	(persona-en-sala persona7 sala1)
)
(:goal (and
	(persona-con-contenido persona2 medicina)
	(persona-con-contenido persona3 medicina)
	(persona-con-contenido persona4 medicina)
	(persona-con-contenido persona5 comida)
	(persona-con-contenido persona5 medicina)
	(persona-con-contenido persona6 medicina)
	(persona-con-contenido persona7 medicina)
))
(:metric minimize (total-cost))
)
