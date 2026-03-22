(define (problem Problema_V22_d1_l8)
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
	(= (total-cost) 0)
	(= (fly-cost deposito sala1) 276)
	(= (fly-cost deposito sala2) 117)
	(= (fly-cost deposito sala3) 161)
	(= (fly-cost deposito sala4) 228)
	(= (fly-cost deposito sala5) 191)
	(= (fly-cost deposito sala6) 96)
	(= (fly-cost deposito sala7) 195)
	(= (fly-cost deposito sala8) 159)
	(= (fly-cost sala1 deposito) 276)
	(= (fly-cost sala1 sala2) 190)
	(= (fly-cost sala1 sala3) 118)
	(= (fly-cost sala1 sala4) 60)
	(= (fly-cost sala1 sala5) 167)
	(= (fly-cost sala1 sala6) 189)
	(= (fly-cost sala1 sala7) 135)
	(= (fly-cost sala1 sala8) 164)
	(= (fly-cost sala2 deposito) 117)
	(= (fly-cost sala2 sala1) 190)
	(= (fly-cost sala2 sala3) 78)
	(= (fly-cost sala2 sala4) 161)
	(= (fly-cost sala2 sala5) 187)
	(= (fly-cost sala2 sala6) 99)
	(= (fly-cost sala2 sala7) 80)
	(= (fly-cost sala2 sala8) 153)
	(= (fly-cost sala3 deposito) 161)
	(= (fly-cost sala3 sala1) 118)
	(= (fly-cost sala3 sala2) 78)
	(= (fly-cost sala3 sala4) 83)
	(= (fly-cost sala3 sala5) 132)
	(= (fly-cost sala3 sala6) 87)
	(= (fly-cost sala3 sala7) 71)
	(= (fly-cost sala3 sala8) 104)
	(= (fly-cost sala4 deposito) 228)
	(= (fly-cost sala4 sala1) 60)
	(= (fly-cost sala4 sala2) 161)
	(= (fly-cost sala4 sala3) 83)
	(= (fly-cost sala4 sala5) 109)
	(= (fly-cost sala4 sala6) 136)
	(= (fly-cost sala4 sala7) 130)
	(= (fly-cost sala4 sala8) 104)
	(= (fly-cost sala5 deposito) 191)
	(= (fly-cost sala5 sala1) 167)
	(= (fly-cost sala5 sala2) 187)
	(= (fly-cost sala5 sala3) 132)
	(= (fly-cost sala5 sala4) 109)
	(= (fly-cost sala5 sala6) 102)
	(= (fly-cost sala5 sala7) 202)
	(= (fly-cost sala5 sala8) 36)
	(= (fly-cost sala6 deposito) 96)
	(= (fly-cost sala6 sala1) 189)
	(= (fly-cost sala6 sala2) 99)
	(= (fly-cost sala6 sala3) 87)
	(= (fly-cost sala6 sala4) 136)
	(= (fly-cost sala6 sala5) 102)
	(= (fly-cost sala6 sala7) 147)
	(= (fly-cost sala6 sala8) 68)
	(= (fly-cost sala7 deposito) 195)
	(= (fly-cost sala7 sala1) 135)
	(= (fly-cost sala7 sala2) 80)
	(= (fly-cost sala7 sala3) 71)
	(= (fly-cost sala7 sala4) 130)
	(= (fly-cost sala7 sala5) 202)
	(= (fly-cost sala7 sala6) 147)
	(= (fly-cost sala7 sala8) 175)
	(= (fly-cost sala8 deposito) 159)
	(= (fly-cost sala8 sala1) 164)
	(= (fly-cost sala8 sala2) 153)
	(= (fly-cost sala8 sala3) 104)
	(= (fly-cost sala8 sala4) 104)
	(= (fly-cost sala8 sala5) 36)
	(= (fly-cost sala8 sala6) 68)
	(= (fly-cost sala8 sala7) 175)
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
	(caja-en-sala caja6 deposito)
	(contenido-en-caja medicina caja6)
	(caja-en-sala caja7 deposito)
	(contenido-en-caja medicina caja7)
	(caja-en-sala caja8 deposito)
	(contenido-en-caja medicina caja8)
	(persona-en-sala persona1 sala1)
	(persona-en-sala persona2 sala7)
	(persona-en-sala persona3 sala8)
	(persona-en-sala persona4 sala5)
	(persona-en-sala persona5 sala2)
	(persona-en-sala persona6 sala6)
	(persona-en-sala persona7 sala3)
	(persona-en-sala persona8 sala2)
)
(:goal (and
	(persona-con-contenido persona2 comida)
	(persona-con-contenido persona2 medicina)
	(persona-con-contenido persona3 comida)
	(persona-con-contenido persona3 medicina)
	(persona-con-contenido persona4 medicina)
	(persona-con-contenido persona5 comida)
	(persona-con-contenido persona5 medicina)
	(persona-con-contenido persona7 medicina)
))
(:metric minimize (total-cost))
)
