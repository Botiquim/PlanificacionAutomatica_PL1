(define (problem CajasyHeridos_P3_1_r1_l4_p4_c4_g4)
(:domain CajasyHeridosTerceraParte)
(:objects
	dron1 - dron
	dron1_brazo1 - brazo
	t1 - transportador
	n0 n1 n2 n3 n4 - num
	depot - sala
	loc1 - sala
	loc2 - sala
	loc3 - sala
	loc4 - sala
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
	(dron-en-sala dron1 depot)
	(brazo-libre dron1_brazo1)
	(brazo-de-dron dron1_brazo1 dron1)
	(dron-libre dron1)
	(transportador-en-sala t1 depot)
	(cajas-en-transportador t1 n0)
	(transportador-libre t1)
	(siguiente n0 n1)
	(siguiente n1 n2)
	(siguiente n2 n3)
	(siguiente n3 n4)
	(caja-en-sala caja1 depot)
	(caja-libre caja1)
	(caja-en-sala caja2 depot)
	(caja-libre caja2)
	(caja-en-sala caja3 depot)
	(caja-libre caja3)
	(caja-en-sala caja4 depot)
	(caja-libre caja4)
	(contenido-en-caja comida caja1)
	(contenido-en-caja comida caja2)
	(contenido-en-caja comida caja3)
	(contenido-en-caja medicina caja4)
	(persona-en-sala persona1 loc4)
	(persona-libre persona1)
	(persona-en-sala persona2 loc3)
	(persona-libre persona2)
	(persona-en-sala persona3 loc3)
	(persona-libre persona3)
	(persona-en-sala persona4 loc1)
	(persona-libre persona4)

	; --- TIEMPOS DE VUELO ENTRE SALAS ---
	(= (fly-cost depot loc1) 179)
	(= (fly-cost depot loc2) 142)
	(= (fly-cost depot loc3) 22)
	(= (fly-cost depot loc4) 249)
	(= (fly-cost loc1 depot) 179)
	(= (fly-cost loc1 loc2) 40)
	(= (fly-cost loc1 loc3) 171)
	(= (fly-cost loc1 loc4) 134)
	(= (fly-cost loc2 depot) 142)
	(= (fly-cost loc2 loc1) 40)
	(= (fly-cost loc2 loc3) 132)
	(= (fly-cost loc2 loc4) 139)
	(= (fly-cost loc3 depot) 22)
	(= (fly-cost loc3 loc1) 171)
	(= (fly-cost loc3 loc2) 132)
	(= (fly-cost loc3 loc4) 231)
	(= (fly-cost loc4 depot) 249)
	(= (fly-cost loc4 loc1) 134)
	(= (fly-cost loc4 loc2) 139)
	(= (fly-cost loc4 loc3) 231)
)
(:goal (and
		(dron-en-sala dron1 depot)
		(persona-con-contenido persona1 comida)
		(persona-con-contenido persona2 comida)
		(persona-con-contenido persona2 medicina)
		(persona-con-contenido persona4 comida)
	))

	(:metric minimize (total-time))
)
