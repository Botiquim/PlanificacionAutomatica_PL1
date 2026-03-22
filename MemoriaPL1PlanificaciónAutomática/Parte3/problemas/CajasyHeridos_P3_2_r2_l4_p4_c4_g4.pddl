(define (problem CajasyHeridos_P3_2_r2_l4_p4_c4_g4)
(:domain CajasyHeridosTerceraParte)
(:objects
	dron1 - dron
	dron1_brazo1 - brazo
	dron2 - dron
	dron2_brazo1 - brazo
	t1 - transportador
	t2 - transportador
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
	(transportador-en-sala t1 depot)
	(cajas-en-transportador t1 n0)
	(transportador-libre t1)
	(transportador-en-sala t2 depot)
	(cajas-en-transportador t2 n0)
	(transportador-libre t2)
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
	(persona-en-sala persona2 loc1)
	(persona-libre persona2)
	(persona-en-sala persona3 loc1)
	(persona-libre persona3)
	(persona-en-sala persona4 loc3)
	(persona-libre persona4)

	; --- TIEMPOS DE VUELO ENTRE SALAS ---
	(= (fly-cost depot loc1) 135)
	(= (fly-cost depot loc2) 189)
	(= (fly-cost depot loc3) 122)
	(= (fly-cost depot loc4) 161)
	(= (fly-cost loc1 depot) 135)
	(= (fly-cost loc1 loc2) 94)
	(= (fly-cost loc1 loc3) 16)
	(= (fly-cost loc1 loc4) 96)
	(= (fly-cost loc2 depot) 189)
	(= (fly-cost loc2 loc1) 94)
	(= (fly-cost loc2 loc3) 107)
	(= (fly-cost loc2 loc4) 39)
	(= (fly-cost loc3 depot) 122)
	(= (fly-cost loc3 loc1) 16)
	(= (fly-cost loc3 loc2) 107)
	(= (fly-cost loc3 loc4) 104)
	(= (fly-cost loc4 depot) 161)
	(= (fly-cost loc4 loc1) 96)
	(= (fly-cost loc4 loc2) 39)
	(= (fly-cost loc4 loc3) 104)
)
(:goal (and
		(dron-en-sala dron1 depot)
		(dron-en-sala dron2 depot)
		(persona-con-contenido persona1 comida)
		(persona-con-contenido persona2 comida)
		(persona-con-contenido persona3 comida)
		(persona-con-contenido persona4 medicina)
	))

	(:metric minimize (total-time))
)
