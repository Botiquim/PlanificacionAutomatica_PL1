(define (problem CajasyHeridosSegundaParteApartadoDosProblema) 
(:domain CajasyHeridosSegundaParteApartadoDos)

(:objects 
    persona1 - persona
    caja1 - caja
    deposito - sala
    sala1 - sala
    dron1 - dron
    brazo1 - brazo            
    t1 - transportador       
    n0 n1 n2 n3 n4 - num      
    comida - contenido
)

(:init
    (persona-en-sala persona1 sala1)
    (caja-en-sala caja1 deposito)
    (dron-en-sala dron1 deposito)
    (contenido-en-caja comida caja1)
    (brazo-libre brazo1)
    (brazo-de-dron brazo1 dron1)
    (transportador-en-sala t1 deposito)
    (cajas-en-transportador t1 n0)
    (siguiente n0 n1)
    (siguiente n1 n2)
    (siguiente n2 n3)
    (siguiente n3 n4)
    (= (total-cost) 0)
    (= (fly-cost deposito sala1) 10) ; Inventamos un coste de 10
    (= (fly-cost sala1 deposito) 10)
)

(:goal (and
    (persona-con-contenido persona1 comida)
))

;; MÉTRICA DE OPTIMIZACIÓN
(:metric minimize (total-cost))

)