(define (problem Problema_V22_d1_l9)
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
	sala9 - sala
	caja1 - caja
	caja2 - caja
	caja3 - caja
	caja4 - caja
	caja5 - caja
	caja6 - caja
	caja7 - caja
	caja8 - caja
	caja9 - caja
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
	persona9 - persona
)
(:init
	(= (total-cost) 0)
	(= (fly-cost deposito sala1) 33)
	(= (fly-cost deposito sala2) 134)
	(= (fly-cost deposito sala3) 199)
	(= (fly-cost deposito sala4) 119)
	(= (fly-cost deposito sala5) 195)
	(= (fly-cost deposito sala6) 109)
	(= (fly-cost deposito sala7) 206)
	(= (fly-cost deposito sala8) 75)
	(= (fly-cost deposito sala9) 172)
	(= (fly-cost sala1 deposito) 33)
	(= (fly-cost sala1 sala2) 110)
	(= (fly-cost sala1 sala3) 167)
	(= (fly-cost sala1 sala4) 88)
	(= (fly-cost sala1 sala5) 176)
	(= (fly-cost sala1 sala6) 77)
	(= (fly-cost sala1 sala7) 183)
	(= (fly-cost sala1 sala8) 43)
	(= (fly-cost sala1 sala9) 140)
	(= (fly-cost sala2 deposito) 134)
	(= (fly-cost sala2 sala1) 110)
	(= (fly-cost sala2 sala3) 116)
	(= (fly-cost sala2 sala4) 58)
	(= (fly-cost sala2 sala5) 69)
	(= (fly-cost sala2 sala6) 86)
	(= (fly-cost sala2 sala7) 73)
	(= (fly-cost sala2 sala8) 92)
	(= (fly-cost sala2 sala9) 99)
	(= (fly-cost sala3 deposito) 199)
	(= (fly-cost sala3 sala1) 167)
	(= (fly-cost sala3 sala2) 116)
	(= (fly-cost sala3 sala4) 84)
	(= (fly-cost sala3 sala5) 152)
	(= (fly-cost sala3 sala6) 92)
	(= (fly-cost sala3 sala7) 130)
	(= (fly-cost sala3 sala8) 125)
	(= (fly-cost sala3 sala9) 27)
	(= (fly-cost sala4 deposito) 119)
	(= (fly-cost sala4 sala1) 88)
	(= (fly-cost sala4 sala2) 58)
	(= (fly-cost sala4 sala3) 84)
	(= (fly-cost sala4 sala5) 123)
	(= (fly-cost sala4 sala6) 31)
	(= (fly-cost sala4 sala7) 117)
	(= (fly-cost sala4 sala8) 51)
	(= (fly-cost sala4 sala9) 59)
	(= (fly-cost sala5 deposito) 195)
	(= (fly-cost sala5 sala1) 176)
	(= (fly-cost sala5 sala2) 69)
	(= (fly-cost sala5 sala3) 152)
	(= (fly-cost sala5 sala4) 123)
	(= (fly-cost sala5 sala6) 153)
	(= (fly-cost sala5 sala7) 30)
	(= (fly-cost sala5 sala8) 161)
	(= (fly-cost sala5 sala9) 146)
	(= (fly-cost sala6 deposito) 109)
	(= (fly-cost sala6 sala1) 77)
	(= (fly-cost sala6 sala2) 86)
	(= (fly-cost sala6 sala3) 92)
	(= (fly-cost sala6 sala4) 31)
	(= (fly-cost sala6 sala5) 153)
	(= (fly-cost sala6 sala7) 147)
	(= (fly-cost sala6 sala8) 34)
	(= (fly-cost sala6 sala9) 65)
	(= (fly-cost sala7 deposito) 206)
	(= (fly-cost sala7 sala1) 183)
	(= (fly-cost sala7 sala2) 73)
	(= (fly-cost sala7 sala3) 130)
	(= (fly-cost sala7 sala4) 117)
	(= (fly-cost sala7 sala5) 30)
	(= (fly-cost sala7 sala6) 147)
	(= (fly-cost sala7 sala8) 161)
	(= (fly-cost sala7 sala9) 128)
	(= (fly-cost sala8 deposito) 75)
	(= (fly-cost sala8 sala1) 43)
	(= (fly-cost sala8 sala2) 92)
	(= (fly-cost sala8 sala3) 125)
	(= (fly-cost sala8 sala4) 51)
	(= (fly-cost sala8 sala5) 161)
	(= (fly-cost sala8 sala6) 34)
	(= (fly-cost sala8 sala7) 161)
	(= (fly-cost sala8 sala9) 98)
	(= (fly-cost sala9 deposito) 172)
	(= (fly-cost sala9 sala1) 140)
	(= (fly-cost sala9 sala2) 99)
	(= (fly-cost sala9 sala3) 27)
	(= (fly-cost sala9 sala4) 59)
	(= (fly-cost sala9 sala5) 146)
	(= (fly-cost sala9 sala6) 65)
	(= (fly-cost sala9 sala7) 128)
	(= (fly-cost sala9 sala8) 98)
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
	(caja-en-sala caja9 deposito)
	(contenido-en-caja medicina caja9)
	(persona-en-sala persona1 sala9)
	(persona-en-sala persona2 sala9)
	(persona-en-sala persona3 sala7)
	(persona-en-sala persona4 sala9)
	(persona-en-sala persona5 sala1)
	(persona-en-sala persona6 sala4)
	(persona-en-sala persona7 sala4)
	(persona-en-sala persona8 sala5)
	(persona-en-sala persona9 sala4)
)
(:goal (and
	(persona-con-contenido persona1 medicina)
	(persona-con-contenido persona2 comida)
	(persona-con-contenido persona3 medicina)
	(persona-con-contenido persona4 comida)
	(persona-con-contenido persona5 medicina)
	(persona-con-contenido persona6 medicina)
	(persona-con-contenido persona7 medicina)
	(persona-con-contenido persona8 medicina)
	(persona-con-contenido persona9 comida)
))
(:metric minimize (total-cost))
)
