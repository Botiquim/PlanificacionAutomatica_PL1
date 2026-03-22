(define (problem CajasyHeridosProblemaGenerado1_r0_l6_p6_c6_g6_ct2)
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
	loc5 - sala
	loc6 - sala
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
	(dron-en-sala dron1 depot)
	(brazo-libre dron1_brazo1)
	(brazo-libre dron1_brazo2)
	(brazo-de-dron dron1_brazo1 dron1)
	(brazo-de-dron dron1_brazo2 dron1)
	(caja-en-sala caja1 depot)
	(caja-en-sala caja2 depot)
	(caja-en-sala caja3 depot)
	(caja-en-sala caja4 depot)
	(caja-en-sala caja5 depot)
	(caja-en-sala caja6 depot)
	(contenido-en-caja comida caja1)
	(contenido-en-caja comida caja2)
	(contenido-en-caja medicina caja3)
	(contenido-en-caja medicina caja4)
	(contenido-en-caja medicina caja5)
	(contenido-en-caja medicina caja6)
	(persona-en-sala persona1 loc3)
	(persona-en-sala persona2 loc6)
	(persona-en-sala persona3 loc2)
	(persona-en-sala persona4 loc5)
	(persona-en-sala persona5 loc1)
	(persona-en-sala persona6 loc4)
)
(:goal (and
		(dron-en-sala dron1 depot)
		(persona-con-contenido persona1 comida)
		(persona-con-contenido persona1 medicina)
		(persona-con-contenido persona2 medicina)
		(persona-con-contenido persona3 medicina)
		(persona-con-contenido persona6 comida)
		(persona-con-contenido persona6 medicina)
	))
)
