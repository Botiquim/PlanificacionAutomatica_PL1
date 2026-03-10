(define (problem CajasyHeridosTerceraParteProblema) 
(:domain CajasyHeridosTerceraParte)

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
    ; --- Posiciones y estados iniciales ---
    (persona-en-sala persona1 sala1)
    (caja-en-sala caja1 deposito)
    (dron-en-sala dron1 deposito)
    (transportador-en-sala t1 deposito)
    
    ; --- Relaciones lógicas ---
    (contenido-en-caja comida caja1)
    (brazo-libre brazo1)
    (brazo-de-dron brazo1 dron1)
    
    ; --- Capacidad del transportador ---
    (cajas-en-transportador t1 n0)
    (siguiente n0 n1)
    (siguiente n1 n2)
    (siguiente n2 n3)
    (siguiente n3 n4)
    (dron-libre dron1)
    (caja-libre caja1)
    (transportador-libre t1)
    (persona-libre persona1)

    ; --- Tiempos de vuelo (antes costes) ---
    (= (fly-cost deposito sala1) 10) 
    (= (fly-cost sala1 deposito) 10)
)

(:goal (and
    (persona-con-contenido persona1 comida)
))

(:metric minimize (total-time))

)