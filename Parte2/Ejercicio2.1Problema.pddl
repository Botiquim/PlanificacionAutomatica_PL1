(define (problem CajasyHeridosSegundaParteProblema) (:domain CajasyHeridosSegundaParte)
(:objects 
    persona1 - persona
    caja1 - caja
    deposito - sala
    sala1 - sala
    dron1 - dron
    brazoIzquierdo brazoDerecho - brazo
    comida - contenido
)

(:init
    (persona-en-sala persona1 sala1)
    (caja-en-sala caja1 deposito)
    (dron-en-sala dron1 deposito)
    (brazo-libre brazoIzquierdo)
    (brazo-libre brazoDerecho)
    (brazo-de-dron brazoIzquierdo dron1)
    (brazo-de-dron brazoDerecho dron1)
    (contenido-en-caja comida caja1)
)

(:goal (and
    (persona-con-contenido persona1 comida)
))

)
