(define (domain CajasyHeridosSegundaParteApartadoDos)

(:requirements :strips :typing :action-costs)

(:types sala caja persona brazo dron contenido transportador num - object

)

(:predicates 
    (caja-en-sala ?c - caja ?s - sala)
    (caja-en-dron ?c - caja ?d - dron)
    (caja-en-transportador ?c - caja ?t - transportador)
    (persona-con-contenido ?p - persona ?co - contenido)
    (contenido-en-caja ?co - contenido ?c - caja)
    (dron-libre ?d - dron)
    (dron-en-sala ?d - dron ?s - sala)   
    (persona-en-sala ?p - persona ?s - sala)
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
    :parameters (?c - caja ?t - transportador ?d - dron ?s - sala ?nActual - num ?nSiguiente - num)
    :precondition (and (dron-en-sala ?d ?s) (transportador-en-sala ?t ?s) (caja-en-dron ?c ?d) (cajas-en-transportador ?t ?nActual) (siguiente ?nActual ?nSiguiente))
    :effect (and (not (caja-en-dron ?c ?d)) (caja-en-transportador ?c ?t) (not (cajas-en-transportador ?t ?nActual)) (cajas-en-transportador ?t ?nSiguiente) (increase (total-cost) 1))
)

(:action coger-caja-del-transportador
    :parameters (?c - caja ?t - transportador ?d - dron ?s - sala ?nAnterior - num ?nActual - num)
    :precondition (and (dron-en-sala ?d ?s) (transportador-en-sala ?t ?s) (caja-en-transportador ?c ?t) (dron-libre ?d) (cajas-en-transportador ?t ?nActual) (siguiente ?nAnterior ?nActual) )
    :effect (and (not (caja-en-transportador ?c ?t)) (not (dron-libre ?d)) (caja-en-dron ?c ?d) (not (cajas-en-transportador ?t ?nActual)) (cajas-en-transportador ?t ?nAnterior)(increase (total-cost) 1))
)

(:action recogerCaja
    :parameters (?c - caja ?d - dron ?s - sala)
    :precondition (and (dron-en-sala ?d ?s) (dron-libre ?d) (caja-en-sala ?c ?s))
    :effect (and (not (caja-en-sala ?c ?s)) (caja-en-dron ?c ?d) (not (dron-libre ?d))(increase (total-cost) 1))
)

(:action entregarCaja
    :parameters (?c - caja ?d - dron ?p - persona ?s - sala ?co - contenido)
    :precondition (and (caja-en-dron ?c ?d) (contenido-en-caja ?co ?c) (persona-en-sala ?p ?s) (dron-en-sala ?d ?s))  
    :effect (and (not (caja-en-dron ?c ?d)) (persona-con-contenido ?p ?co) (dron-libre ?d)(increase (total-cost) 1))    
)



)

