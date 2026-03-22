(define (problem CajasyHeridosProblemaGenerado1_r0_l10_p10_c10_g10_ct2)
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
	loc7 - sala
	loc8 - sala
	loc9 - sala
	loc10 - sala
	caja1 - caja
	caja2 - caja
	caja3 - caja
	caja4 - caja
	caja5 - caja
	caja6 - caja
	caja7 - caja
	caja8 - caja
	caja9 - caja
	caja10 - caja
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
	persona10 - persona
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
	(caja-en-sala caja7 depot)
	(caja-en-sala caja8 depot)
	(caja-en-sala caja9 depot)
	(caja-en-sala caja10 depot)
	(contenido-en-caja comida caja1)
	(contenido-en-caja comida caja2)
	(contenido-en-caja comida caja3)
	(contenido-en-caja medicina caja4)
	(contenido-en-caja medicina caja5)
	(contenido-en-caja medicina caja6)
	(contenido-en-caja medicina caja7)
	(contenido-en-caja medicina caja8)
	(contenido-en-caja medicina caja9)
	(contenido-en-caja medicina caja10)
	(persona-en-sala persona1 loc4)
	(persona-en-sala persona2 loc6)
	(persona-en-sala persona3 loc8)
	(persona-en-sala persona4 loc10)
	(persona-en-sala persona5 loc3)
	(persona-en-sala persona6 loc4)
	(persona-en-sala persona7 loc3)
	(persona-en-sala persona8 loc7)
	(persona-en-sala persona9 loc9)
	(persona-en-sala persona10 loc2)
)
(:goal (and
		(dron-en-sala dron1 depot)
		(persona-con-contenido persona1 medicina)
		(persona-con-contenido persona2 medicina)
		(persona-con-contenido persona3 medicina)
		(persona-con-contenido persona4 medicina)
		(persona-con-contenido persona5 medicina)
		(persona-con-contenido persona6 comida)
		(persona-con-contenido persona8 comida)
		(persona-con-contenido persona9 medicina)
		(persona-con-contenido persona10 comida)
		(persona-con-contenido persona10 medicina)
	))
)
