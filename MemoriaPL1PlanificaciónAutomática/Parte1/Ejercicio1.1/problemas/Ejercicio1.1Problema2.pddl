(define (problem CajasyHeridosSegundoProblema) (:domain CajasyHeridos)
(:objects 
    persona1 - persona
    persona2 - persona
    caja1 - caja
    caja2 - caja
    caja3 - caja
    deposito - sala
    sala1 - sala
    dron1 - dron
    brazoIzquierdo brazoDerecho - brazo
    comida - contenido
    medicina - contenido
)

(:init
    (persona-en-sala persona1 sala1)
    (persona-en-sala persona2 sala1)
    (caja-en-sala caja1 deposito)
    (caja-en-sala caja2 deposito)
    (caja-en-sala caja3 deposito)
    (dron-en-sala dron1 deposito)
    (brazo-libre brazoIzquierdo)
    (brazo-libre brazoDerecho)
    (brazo-de-dron brazoIzquierdo dron1)
    (brazo-de-dron brazoDerecho dron1)
    (contenido-en-caja comida caja1)
    (contenido-en-caja medicina caja2)
    (contenido-en-caja comida caja3)
)

(:goal (and
    (persona-con-contenido persona1 comida)
    (persona-con-contenido persona2 medicina)
))

)
