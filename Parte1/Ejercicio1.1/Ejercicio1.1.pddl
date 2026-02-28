
(define (domain CajasyHeridos)

(:requirements :strips :typing)

(:types sala caja persona brazo dron contenido - object

)

(:predicates 
    (caja-en-sala ?c - caja ?s - sala)
    (caja-en-brazo ?c - caja ?b - brazo)
    (persona-con-contenido ?p - persona ?co - contenido)
    (contenido-en-caja ?co - contenido ?c - caja)
    (brazo-libre ?b - brazo)
    (dron-en-sala ?d - dron ?s - sala)   
    (persona-en-sala ?p - persona ?s - sala)
    (brazo-de-dron ?b - brazo ?d - dron)
)



(:action volar
    :parameters (?d - dron ?from - sala ?to - sala)
    :precondition (and (dron-en-sala ?d ?from))
    :effect (and (not (dron-en-sala ?d ?from)) (dron-en-sala ?d ?to))
)

(:action recogerCaja
    :parameters (?c - caja ?b - brazo ?d - dron ?s - sala)
    :precondition (and (dron-en-sala ?d ?s) (brazo-libre ?b) (caja-en-sala ?c ?s) (brazo-de-dron ?b ?d))
    :effect (and (not (caja-en-sala ?c ?s)) (caja-en-brazo ?c ?b) (not (brazo-libre ?b)))
)

(:action entregarCaja
    :parameters (?c - caja ?b - brazo ?d - dron ?p - persona ?s - sala ?co - contenido)
    :precondition (and (caja-en-brazo ?c ?b) (contenido-en-caja ?co ?c) (persona-en-sala ?p ?s) (dron-en-sala ?d ?s) (brazo-de-dron ?b ?d))  
    :effect (and (not (caja-en-brazo ?c ?b)) (persona-con-contenido ?p ?co) (brazo-libre ?b))    
    
)



)

