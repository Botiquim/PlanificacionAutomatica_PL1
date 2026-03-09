(define (domain CajasyHeridosSegundaParteApartadoDos)

(:requirements :strips :typing :action-costs)

(:types sala caja persona brazo dron contenido transportador num - object

)

(:predicates 
    (caja-en-sala ?c - caja ?s - sala)
    (caja-en-brazo ?c - caja ?b - brazo)
    (caja-en-transportador ?c - caja ?t - transportador)
    (persona-con-contenido ?p - persona ?co - contenido)
    (contenido-en-caja ?co - contenido ?c - caja)
    (brazo-libre ?b - brazo)
    (dron-en-sala ?d - dron ?s - sala)   
    (persona-en-sala ?p - persona ?s - sala)
    (brazo-de-dron ?b - brazo ?d - dron)
    (transportador-en-sala ?t - transportador ?s - sala)
    (siguiente ?numA ?numB - num)
    (cajas-en-transportador ?t - transportador ?n - num)
    

)

(:functions 
    (total-cost)
    (fly-cost ?origen ?destino - sala)
)


(:action volar
    :parameters (?d - dron ?from - sala ?to - sala)
    :precondition (and (dron-en-sala ?d ?from))
    :effect (and (not (dron-en-sala ?d ?from)) (dron-en-sala ?d ?to)(increase (total-cost) (fly-cost ?from ?to))) )


(:action mover-transportador
    :parameters (?t - transportador ?d - dron ?from - sala ?to - sala)
    :precondition (and (dron-en-sala ?d ?from) (transportador-en-sala ?t ?from))
    :effect (and (not (dron-en-sala ?d ?from)) (dron-en-sala ?d ?to) (not (transportador-en-sala ?t ?from)) (transportador-en-sala ?t ?to)
    (increase (total-cost) (fly-cost ?from ?to))
    )
)


(:action poner-caja-en-transportador
    :parameters (?c - caja ?t - transportador ?b - brazo ?d - dron ?s - sala ?nActual - num ?nSiguiente - num)
    :precondition (and (dron-en-sala ?d ?s) (transportador-en-sala ?t ?s) (caja-en-brazo ?c ?b) (brazo-de-dron ?b ?d) (cajas-en-transportador ?t ?nActual) (siguiente ?nActual ?nSiguiente))
    :effect (and (not (caja-en-brazo ?c ?b)) (brazo-libre ?b) (caja-en-transportador ?c ?t) (not (cajas-en-transportador ?t ?nActual)) (cajas-en-transportador ?t ?nSiguiente) (increase (total-cost) 1))
)

(:action coger-caja-del-transportador
    :parameters (?c - caja ?t - transportador ?b - brazo ?d - dron ?s - sala ?nAnterior - num ?nActual - num)
    :precondition (and (dron-en-sala ?d ?s) (transportador-en-sala ?t ?s) (caja-en-transportador ?c ?t) (brazo-libre ?b) (brazo-de-dron ?b ?d) (cajas-en-transportador ?t ?nActual) (siguiente ?nAnterior ?nActual) )
    :effect (and (not (caja-en-transportador ?c ?t)) (not (brazo-libre ?b)) (caja-en-brazo ?c ?b) (not (cajas-en-transportador ?t ?nActual)) (cajas-en-transportador ?t ?nAnterior)(increase (total-cost) 1))
)

(:action recogerCaja
    :parameters (?c - caja ?b - brazo ?d - dron ?s - sala)
    :precondition (and (dron-en-sala ?d ?s) (brazo-libre ?b) (caja-en-sala ?c ?s) (brazo-de-dron ?b ?d))
    :effect (and (not (caja-en-sala ?c ?s)) (caja-en-brazo ?c ?b) (not (brazo-libre ?b))(increase (total-cost) 1))
)

(:action entregarCaja
    :parameters (?c - caja ?b - brazo ?d - dron ?p - persona ?s - sala ?co - contenido)
    :precondition (and (caja-en-brazo ?c ?b) (contenido-en-caja ?co ?c) (persona-en-sala ?p ?s) (dron-en-sala ?d ?s) (brazo-de-dron ?b ?d))  
    :effect (and (not (caja-en-brazo ?c ?b)) (persona-con-contenido ?p ?co) (brazo-libre ?b)(increase (total-cost) 1))    
)



)

