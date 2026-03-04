(define (problem CajasyHeridosProblemaGenerado1_r0_l4_p4_c4_g4_ct2)
(:domain CajasyHeridos)
(:objects
	dron1 - dron
	dron1_brazo1 - brazo
	dron1_brazo2 - brazo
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
	(brazo-libre dron1_brazo2)
	(brazo-de-dron dron1_brazo1 dron1)
	(brazo-de-dron dron1_brazo2 dron1)
	(caja-en-sala caja1 depot)
	(caja-en-sala caja2 depot)
	(caja-en-sala caja3 depot)
	(caja-en-sala caja4 depot)
	(contenido-en-caja comida caja1)
	(contenido-en-caja comida caja2)
	(contenido-en-caja comida caja3)
	(contenido-en-caja medicina caja4)
	(persona-en-sala persona1 loc3)
	(persona-en-sala persona2 loc3)
	(persona-en-sala persona3 loc4)
	(persona-en-sala persona4 loc2)
)
(:goal (and
		(dron-en-sala dron1 depot)
		(persona-con-contenido persona1 comida)
		(persona-con-contenido persona2 comida)
		(persona-con-contenido persona3 comida)
		(persona-con-contenido persona3 medicina)
	))
)
