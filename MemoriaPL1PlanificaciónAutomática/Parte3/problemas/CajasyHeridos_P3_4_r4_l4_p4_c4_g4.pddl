(define (problem CajasyHeridos_P3_4_r4_l4_p4_c4_g4)
(:domain CajasyHeridosTerceraParte)
(:objects
	dron1 - dron
	dron1_brazo1 - brazo
	dron2 - dron
	dron2_brazo1 - brazo
	dron3 - dron
	dron3_brazo1 - brazo
	dron4 - dron
	dron4_brazo1 - brazo
	t1 - transportador
	t2 - transportador
	t3 - transportador
	t4 - transportador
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
	(dron-en-sala dron2 depot)
	(brazo-libre dron2_brazo1)
	(brazo-de-dron dron2_brazo1 dron2)
	(dron-libre dron2)
	(dron-en-sala dron3 depot)
	(brazo-libre dron3_brazo1)
	(brazo-de-dron dron3_brazo1 dron3)
	(dron-libre dron3)
	(dron-en-sala dron4 depot)
	(brazo-libre dron4_brazo1)
	(brazo-de-dron dron4_brazo1 dron4)
	(dron-libre dron4)
	(transportador-en-sala t1 depot)
	(cajas-en-transportador t1 n0)
	(transportador-libre t1)
	(transportador-en-sala t2 depot)
	(cajas-en-transportador t2 n0)
	(transportador-libre t2)
	(transportador-en-sala t3 depot)
	(cajas-en-transportador t3 n0)
	(transportador-libre t3)
	(transportador-en-sala t4 depot)
	(cajas-en-transportador t4 n0)
	(transportador-libre t4)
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
	(contenido-en-caja medicina caja3)
	(contenido-en-caja medicina caja4)
	(persona-en-sala persona1 loc1)
	(persona-libre persona1)
	(persona-en-sala persona2 loc4)
	(persona-libre persona2)
	(persona-en-sala persona3 loc3)
	(persona-libre persona3)
	(persona-en-sala persona4 loc4)
	(persona-libre persona4)

	; --- TIEMPOS DE VUELO ENTRE SALAS ---
	(= (fly-cost depot loc1) 189)
	(= (fly-cost depot loc2) 216)
	(= (fly-cost depot loc3) 229)
	(= (fly-cost depot loc4) 129)
	(= (fly-cost loc1 depot) 189)
	(= (fly-cost loc1 loc2) 28)
	(= (fly-cost loc1 loc3) 67)
	(= (fly-cost loc1 loc4) 61)
	(= (fly-cost loc2 depot) 216)
	(= (fly-cost loc2 loc1) 28)
	(= (fly-cost loc2 loc3) 54)
	(= (fly-cost loc2 loc4) 88)
	(= (fly-cost loc3 depot) 229)
	(= (fly-cost loc3 loc1) 67)
	(= (fly-cost loc3 loc2) 54)
	(= (fly-cost loc3 loc4) 105)
	(= (fly-cost loc4 depot) 129)
	(= (fly-cost loc4 loc1) 61)
	(= (fly-cost loc4 loc2) 88)
	(= (fly-cost loc4 loc3) 105)
)
(:goal (and
		(dron-en-sala dron1 depot)
		(dron-en-sala dron2 depot)
		(dron-en-sala dron3 depot)
		(dron-en-sala dron4 depot)
		(persona-con-contenido persona2 comida)
		(persona-con-contenido persona2 medicina)
		(persona-con-contenido persona3 comida)
		(persona-con-contenido persona3 medicina)
	))

	(:metric minimize (total-time))
)
