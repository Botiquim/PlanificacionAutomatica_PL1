#!/usr/bin/env python3

#EJERCICIO 1.2: Generador de Problemas en Python

########################################################################################
# Problem instance generator skeleton for emergencies drones domain.
# Based on the Linköping University TDDD48 2021 course.
# https://www.ida.liu.se/~TDDD48/labs/2021/lab1/index.en.shtml
#
# You mainly have to change the parts marked as TODO.
#
########################################################################################


from optparse import OptionParser
import random
import math
import sys

########################################################################################
# Hard-coded options
########################################################################################

# Crates will have different contents, such as food and medicine.
# You can change this to generate other contents if you want.

content_types = ["comida", "medicina"]


########################################################################################
# Random seed
########################################################################################

# Set seed to 0 if you want more predictability...
# random.seed(0);

########################################################################################
# Helper functions
########################################################################################

# We associate each sala with x/y coordinates.  These coordinates
# won't actually be used explicitly in the domain, but we *will*
# eventually use them implicitly by using *distances* in order to
# calculate flight times.
#
# This function returns the euclidean distance between two locations.
# The locations are given via their integer index.  You won't have to
# use this other than indirectly through the flight cost function.
def distance(location_coords, location_num1, location_num2):
    x1 = location_coords[location_num1][0]
    y1 = location_coords[location_num1][1]
    x2 = location_coords[location_num2][0]
    y2 = location_coords[location_num2][1]
    return math.sqrt((x1 - x2) ** 2 + (y1 - y2) ** 2)


# This function returns the action cost of flying between two
# locations supplied by their integer indexes.  You can use this
# function when you extend the problem generator to generate action
# costs.
def flight_cost(location_coords, location_num1, location_num2):
    return int(distance(location_coords, location_num1, location_num2)) + 1


# When you run this script you specify the *total* number of crates
# you want.  The function below determines randomly which crates
# will have a specific type of contents.  crates_with_contents[0]
# is a list of crates containing content_types[0] (in our
# example "food"), and so on.
# Note: Will have at least one caja per type!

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

        # If we have 10 medicine and 4 food, with 7 people,
        # we can support at most 7+4=11 goals.
        maxgoals = sum(min(num_crates, options.persons) for num_crates in num_crates_with_contents)

        # Check if the randomization supports the number of goals we want to generate.
        # Otherwise, try to randomize again.
        if options.goals <= maxgoals:
            # Done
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


# This function populates the location_coords list with an X and Y
# coordinate for each sala.  You won't have to use this other than
# indirectly through the flight cost function.
def setup_location_coords(options):
    location_coords = [(0, 0)]  # For the depot
    for x in range(1, options.locations + 1):
        location_coords.append((random.randint(1, 200), random.randint(1, 200)))

    print("Posiciones de las salas:", location_coords)
    return location_coords


# This function generates a random set of goals.
# After you run this, need[personid][contentid] is true if and only if
# the goal is for the persona to have a caja with the specified content.
# You will use this to create goal statements in PDDL.
def setup_person_needs(options, crates_with_contents):
    need = [[False for i in range(len(content_types))] for j in range(options.persons)]
    goals_per_contents = [0 for i in range(len(content_types))]

    for goalnum in range(options.goals):

        generated = False
        while not generated:
            rand_person = random.randint(0, options.persons - 1)
            rand_content = random.randint(0, len(content_types) - 1)
            # If we have enough crates with that content
            # and the persona doesn't already need that content
            if (goals_per_contents[rand_content] < len(crates_with_contents[rand_content])
                    and not need[rand_person][rand_content]):
                need[rand_person][rand_content] = True
                goals_per_contents[rand_content] += 1
                generated = True
    return need


########################################################################################
# Main program
########################################################################################

def main():
    # Take in all arguments and print them to standard output

    parser = OptionParser(usage='python generator.py [-help] opciones...')
    parser.add_option('-d', '--drones', metavar='NUM', dest='drones', action='store', type=int, help='el número de drones')
    parser.add_option('-r', '--carriers', metavar='NUM', type=int, dest='carriers',
                      help='el número de carriers (portadores), para futuras prácticas; usa 0 para omitirlos')
    parser.add_option('-l', '--locations', metavar='NUM', type=int, dest='locations',
                      help='el número de salas aparte del depósito')
    parser.add_option('-p', '--persons', metavar='NUM', type=int, dest='persons', help='el número de personas')
    parser.add_option('-c', '--crates', metavar='NUM', type=int, dest='crates', help='el número de cajas disponibles')
    parser.add_option('-g', '--goals', metavar='NUM', type=int, dest='goals',
                      help='el número de metas asignadas (cajas a entregar)')

    (options, args) = parser.parse_args()

    if options.drones is None:
        print("Debes especificar --drones (usa --help para más ayuda)")
        sys.exit(1)

    if options.carriers is None:
        print("Debes especificar --carriers (usa --help para más ayuda)")
        sys.exit(1)

    if options.locations is None:
        print("Debes especificar --locations (usa --help para más ayuda)")
        sys.exit(1)

    if options.persons is None:
        print("Debes especificar --persons (usa --help para más ayuda)")
        sys.exit(1)

    if options.crates is None:
        print("Debes especificar --crates (usa --help para más ayuda)")
        sys.exit(1)

    if options.goals is None:
        print("Debes especificar --goals (usa --help para más ayuda)")
        sys.exit(1)

    if options.goals > options.crates:
        print("No puedes tener más metas que cajas")
        sys.exit(1)

    if len(content_types) > options.crates:
        print("No puedes tener más tipos de contenido que cajas:", content_types)
        sys.exit(1)

    if options.goals > len(content_types) * options.persons:
        print("Para", options.persons, "personas, puedes tener como máximo", len(content_types) * options.persons, "metas")
        sys.exit(1)

    print("Drones\t\t", options.drones)
    print("Carriers\t", options.carriers)
    print("Salas\t\t", options.locations)
    print("Personas\t", options.persons)
    print("Cajas\t\t", options.crates)
    print("Metas\t\t", options.goals)

    # Setup all lists of objects

    # These lists contain the names of all Drones, locations, and so on.

    dron = []
    persona = []
    caja = []
    carrier = []
    sala = []

    sala.append("depot")
    for x in range(options.locations):
        sala.append("loc" + str(x + 1))
    for x in range(options.drones):
        dron.append("dron" + str(x + 1))
    #for x in range(options.carriers):
    #   carrier.append("carrier" + str(x + 1))
    for x in range(options.persons):
        persona.append("persona" + str(x + 1))
    for x in range(options.crates):
        caja.append("caja" + str(x + 1))
    
    # Determine the set of crates for each content.
    crates_with_contents = setup_content_types(options)

    # Generates coordinates for each sala.
    location_coords = setup_location_coords(options)

    # Determine which types of content each persona needs.
    need = setup_person_needs(options, crates_with_contents)

    # Define a problem name
    problem_name = "CajasyHeridosProblemaGenerado" + str(options.drones) + "_r" + str(options.carriers) + \
                   "_l" + str(options.locations) + "_p" + str(options.persons) + "_c" + str(options.crates) + \
                   "_g" + str(options.goals) + "_ct" + str(len(content_types))

    # Open output file
    with open(problem_name + ".pddl", 'w') as f:
        # Write the initial part of the problem

        f.write("(define (problem " + problem_name + ")\n")
        f.write("(:domain CajasyHeridos)\n")
        f.write("(:objects\n")

        ######################################################################
        # Write objects

        for x in dron:
            f.write("\t" + x + " - dron\n")
            f.write("\t" + x + "_brazo1 - brazo\n")
            f.write("\t" + x + "_brazo2 - brazo\n")

        for x in sala:
            f.write("\t" + x + " - sala\n")

        for x in caja:
            f.write("\t" + x + " - caja\n")

        for x in content_types:
            f.write("\t" + x + " - contenido\n")

        for x in persona:
            f.write("\t" + x + " - persona\n")

        # for x in carrier:
        #    f.write("\t" + x + " - carrier\n")

        f.write(")\n")

        ######################################################################
        # Generate an initial state

        f.write("(:init\n")

        for d in dron:
            f.write("\t(dron-en-sala " + d + " depot)\n")
            f.write("\t(brazo-libre " + d + "_brazo1)\n")
            f.write("\t(brazo-libre " + d + "_brazo2)\n")
            f.write("\t(brazo-de-dron " + d + "_brazo1 " + d + ")\n")
            f.write("\t(brazo-de-dron " + d + "_brazo2 " + d + ")\n")

        for c in caja:
            f.write("\t(caja-en-sala " + c + " depot)\n")

        for idx_content in range(len(content_types)):
            contenido_actual = content_types[idx_content]
            for c in crates_with_contents[idx_content]:
                f.write("\t(contenido-en-caja " + contenido_actual + " " + c + ")\n")

        salas_sin_deposito = sala[1:] 
        for p in persona:
            sala_asignada = random.choice(salas_sin_deposito)
            f.write("\t(persona-en-sala " + p + " " + sala_asignada + ")\n")

        f.write(")\n")

        ######################################################################
        # Write Goals

        f.write("(:goal (and\n")

        # All Drones should end up at the depot
        for x in dron:
            f.write("\t\t(dron-en-sala " + x + " depot)\n")

        for x in range(options.persons):
            for y in range(len(content_types)):
                if need[x][y]:
                    person_name = persona[x]
                    content_name = content_types[y]
                    f.write("\t\t(persona-con-contenido " + person_name + " " + content_name + ")\n")

        f.write("\t))\n")
        f.write(")\n")


if __name__ == '__main__':
    main()