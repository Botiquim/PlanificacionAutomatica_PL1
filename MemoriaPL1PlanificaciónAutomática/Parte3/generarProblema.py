#!/usr/bin/env python3

# EJERCICIO 3: Generador de Problemas en Python (Concurrencia, Transportadores múltiples y Tiempos)

from optparse import OptionParser
import random
import math
import sys

content_types = ["comida", "medicina"]

def distance(location_coords, location_num1, location_num2):
    x1 = location_coords[location_num1][0]
    y1 = location_coords[location_num1][1]
    x2 = location_coords[location_num2][0]
    y2 = location_coords[location_num2][1]
    return math.sqrt((x1 - x2) ** 2 + (y1 - y2) ** 2)

def flight_cost(location_coords, location_num1, location_num2):
    return int(distance(location_coords, location_num1, location_num2)) + 1

def setup_content_types(options):
    while True:
        num_crates_with_contents = []
        crates_left = options.crates
        for x in range(len(content_types) - 1):
            types_after_this = len(content_types) - x - 1
            max_now = crates_left - types_after_this
            num = random.randint(1, max_now)
            num_crates_with_contents.append(num)
            crates_left -= num
        num_crates_with_contents.append(crates_left)

        maxgoals = sum(min(num_crates, options.persons) for num_crates in num_crates_with_contents)

        if options.goals <= maxgoals:
            break

    print()
    print("Tipos\tCantidades")
    for x in range(len(num_crates_with_contents)):
        if num_crates_with_contents[x] > 0:
            print(content_types[x] + "\t " + str(num_crates_with_contents[x]))

    crates_with_contents = []
    counter = 1
    for x in range(len(content_types)):
        crates = []
        for y in range(num_crates_with_contents[x]):
            crates.append("caja" + str(counter))
            counter += 1
        crates_with_contents.append(crates)

    return crates_with_contents

def setup_location_coords(options):
    location_coords = [(0, 0)]  
    for x in range(1, options.locations + 1):
        location_coords.append((random.randint(1, 200), random.randint(1, 200)))

    print("Posiciones de las salas:", location_coords)
    return location_coords

def setup_person_needs(options, crates_with_contents):
    need = [[False for i in range(len(content_types))] for j in range(options.persons)]
    goals_per_contents = [0 for i in range(len(content_types))]

    for goalnum in range(options.goals):
        generated = False
        while not generated:
            rand_person = random.randint(0, options.persons - 1)
            rand_content = random.randint(0, len(content_types) - 1)
            if (goals_per_contents[rand_content] < len(crates_with_contents[rand_content])
                    and not need[rand_person][rand_content]):
                need[rand_person][rand_content] = True
                goals_per_contents[rand_content] += 1
                generated = True
    return need


def main():
    parser = OptionParser(usage='python generator.py [-help] opciones...')
    parser.add_option('-d', '--drones', metavar='NUM', dest='drones', action='store', type=int, help='el número de drones')
    parser.add_option('-r', '--carriers', metavar='NUM', type=int, dest='carriers', help='el número de transportadores')
    parser.add_option('-l', '--locations', metavar='NUM', type=int, dest='locations', help='el número de salas')
    parser.add_option('-p', '--persons', metavar='NUM', type=int, dest='persons', help='el número de personas')
    parser.add_option('-c', '--crates', metavar='NUM', type=int, dest='crates', help='el número de cajas')
    parser.add_option('-g', '--goals', metavar='NUM', type=int, dest='goals', help='el número de metas')

    (options, args) = parser.parse_args()

    if options.drones is None or options.carriers is None or options.locations is None or options.persons is None or options.crates is None or options.goals is None:
        print("Faltan argumentos. Usa --help para más ayuda.")
        sys.exit(1)

    print("Drones\t\t", options.drones)
    print("Carriers\t", options.carriers)
    print("Salas\t\t", options.locations)
    print("Personas\t", options.persons)
    print("Cajas\t\t", options.crates)
    print("Metas\t\t", options.goals)

    dron = []
    transportador = []
    persona = []
    caja = []
    sala = []

    sala.append("depot")
    for x in range(options.locations):
        sala.append("loc" + str(x + 1))
    for x in range(options.drones):
        dron.append("dron" + str(x + 1))
    for x in range(options.carriers):
        transportador.append("t" + str(x + 1))
    for x in range(options.persons):
        persona.append("persona" + str(x + 1))
    for x in range(options.crates):
        caja.append("caja" + str(x + 1))
    
    crates_with_contents = setup_content_types(options)
    location_coords = setup_location_coords(options)
    need = setup_person_needs(options, crates_with_contents)

    # Cambio en el nombre para diferenciarlo como Parte 3
    problem_name = "CajasyHeridos_P3_" + str(options.drones) + "_r" + str(options.carriers) + \
                   "_l" + str(options.locations) + "_p" + str(options.persons) + "_c" + str(options.crates) + \
                   "_g" + str(options.goals)

    with open(problem_name + ".pddl", 'w') as f:
        f.write("(define (problem " + problem_name + ")\n")
        f.write("(:domain CajasyHeridosTerceraParte)\n") 
        f.write("(:objects\n")

        for x in dron:
            f.write("\t" + x + " - dron\n")
            f.write("\t" + x + "_brazo1 - brazo\n")

        # Ahora generamos tantos transportadores como nos pidan
        for x in transportador:
            f.write("\t" + x + " - transportador\n")

        f.write("\tn0 n1 n2 n3 n4 - num\n")

        for x in sala:
            f.write("\t" + x + " - sala\n")

        for x in caja:
            f.write("\t" + x + " - caja\n")

        for x in content_types:
            f.write("\t" + x + " - contenido\n")

        for x in persona:
            f.write("\t" + x + " - persona\n")

        f.write(")\n")

        f.write("(:init\n")

        # INICIALIZACIÓN DE DRONES Y SUS CERROJOS (LOCKS)
        for d in dron:
            f.write("\t(dron-en-sala " + d + " depot)\n")
            f.write("\t(brazo-libre " + d + "_brazo1)\n")
            f.write("\t(brazo-de-dron " + d + "_brazo1 " + d + ")\n")
            f.write("\t(dron-libre " + d + ")\n") # Cerrojo de concurrencia

        # INICIALIZACIÓN DE TRANSPORTADORES Y SUS CERROJOS
        for t in transportador:
            f.write("\t(transportador-en-sala " + t + " depot)\n")
            f.write("\t(cajas-en-transportador " + t + " n0)\n")
            f.write("\t(transportador-libre " + t + ")\n") # Cerrojo de concurrencia

        # Lógica de los números para la capacidad
        f.write("\t(siguiente n0 n1)\n")
        f.write("\t(siguiente n1 n2)\n")
        f.write("\t(siguiente n2 n3)\n")
        f.write("\t(siguiente n3 n4)\n")

        # INICIALIZACIÓN DE CAJAS Y SUS CERROJOS
        for c in caja:
            f.write("\t(caja-en-sala " + c + " depot)\n")
            f.write("\t(caja-libre " + c + ")\n") # Cerrojo de concurrencia

        for idx_content in range(len(content_types)):
            contenido_actual = content_types[idx_content]
            for c in crates_with_contents[idx_content]:
                f.write("\t(contenido-en-caja " + contenido_actual + " " + c + ")\n")

        # INICIALIZACIÓN DE PERSONAS Y SUS CERROJOS
        salas_sin_deposito = sala[1:] 
        for p in persona:
            sala_asignada = random.choice(salas_sin_deposito)
            f.write("\t(persona-en-sala " + p + " " + sala_asignada + ")\n")
            f.write("\t(persona-libre " + p + ")\n") # Cerrojo de concurrencia

        f.write("\n\t; --- TIEMPOS DE VUELO ENTRE SALAS ---\n")
        for i in range(len(sala)):
            for j in range(len(sala)):
                if i != j: 
                    coste = flight_cost(location_coords, i, j)
                    f.write("\t(= (fly-cost " + sala[i] + " " + sala[j] + ") " + str(coste) + ")\n")

        f.write(")\n")

        f.write("(:goal (and\n")

        for x in dron:
            f.write("\t\t(dron-en-sala " + x + " depot)\n")

        for x in range(options.persons):
            for y in range(len(content_types)):
                if need[x][y]:
                    person_name = persona[x]
                    content_name = content_types[y]
                    f.write("\t\t(persona-con-contenido " + person_name + " " + content_name + ")\n")

        f.write("\t))\n")

        f.write("\n\t(:metric minimize (total-time))\n")

        f.write(")\n")

if __name__ == '__main__':
    main()