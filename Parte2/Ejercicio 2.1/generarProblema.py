#!/usr/bin/env python3

from optparse import OptionParser
import random
import math
import sys

content_types = ["comida", "medicina"]

def distance(location_coords, location_num1, location_num2):
    x1, y1 = location_coords[location_num1]
    x2, y2 = location_coords[location_num2]
    return math.sqrt((x1 - x2) ** 2 + (y1 - y2) ** 2)

def setup_content_types(options):
    while True:
        num_crates_with_contents = []
        crates_left = options.crates
        for x in range(len(content_types) - 1):
            num = random.randint(1, crates_left - (len(content_types) - x - 1))
            num_crates_with_contents.append(num)
            crates_left -= num
        num_crates_with_contents.append(crates_left)
        maxgoals = sum(min(num, options.persons) for num in num_crates_with_contents)
        if options.goals <= maxgoals: break

    crates_with_contents = []
    counter = 1
    for x in range(len(content_types)):
        crates = ["caja" + str(counter + y) for y in range(num_crates_with_contents[x])]
        counter += num_crates_with_contents[x]
        crates_with_contents.append(crates)
    return crates_with_contents

def setup_location_coords(options):
    return [(random.randint(1, 200), random.randint(1, 200)) for _ in range(options.locations + 1)]

def setup_person_needs(options, crates_with_contents):
    need = [[False for _ in content_types] for _ in range(options.persons)]
    goals_per_contents = [0 for _ in content_types]
    for _ in range(options.goals):
        generated = False
        while not generated:
            p, c = random.randint(0, options.persons-1), random.randint(0, len(content_types)-1)
            if goals_per_contents[c] < len(crates_with_contents[c]) and not need[p][c]:
                need[p][c] = True
                goals_per_contents[c] += 1
                generated = True
    return need

def main():
    parser = OptionParser()
    parser.add_option('-d', '--drones', type=int, dest='drones')
    parser.add_option('-l', '--locations', type=int, dest='locations')
    parser.add_option('-p', '--persons', type=int, dest='persons')
    parser.add_option('-c', '--crates', type=int, dest='crates')
    parser.add_option('-g', '--goals', type=int, dest='goals')
    (options, args) = parser.parse_args()

    # Nombres de salas: "deposito" y "salaX" para coincidir con PDDL 
    salas = ["deposito"] + ["sala" + str(i+1) for i in range(options.locations)]
    drones = ["dron" + str(i+1) for i in range(options.drones)]
    
    crates_with_contents = setup_content_types(options)
    need = setup_person_needs(options, crates_with_contents)

    problem_name = f"CajasyHeridos_P2_d{options.drones}_l{options.locations}"
    with open(problem_name + ".pddl", 'w') as f:
        f.write(f"(define (problem {problem_name})\n(:domain CajasyHeridosSegundaParte)\n")
        
        # --- OBJETOS ---
        f.write("(:objects\n")
        for d in drones:
            f.write(f"\t{d} - dron\n\t{d}_brazo1 - brazo\n") # Se mantiene el tipo brazo para los parámetros [cite: 3, 6]
        f.write("\tt1 - transportador\n\tn0 n1 n2 n3 n4 - num\n")
        for s in salas: f.write(f"\t{s} - sala\n")
        for x in range(1, options.crates + 1): f.write(f"\tcaja{x} - caja\n")
        for ct in content_types: f.write(f"\t{ct} - contenido\n")
        for i in range(1, options.persons + 1): f.write(f"\tpersona{i} - persona\n")
        f.write(")\n")

        # --- ESTADO INICIAL ---
        f.write("(:init\n")
        for d in drones:
            f.write(f"\t(dron-en-sala {d} deposito)\n")
            f.write(f"\t(dron-libre {d})\n") # Usamos dron-libre en lugar de brazo-libre [cite: 1, 7]
        
        f.write("\t(transportador-en-sala t1 deposito)\n") # 
        f.write("\t(cajas-en-transportador t1 n0)\n") # 
        f.write("\t(siguiente n0 n1) (siguiente n1 n2) (siguiente n2 n3) (siguiente n3 n4)\n") # 

        for idx, content in enumerate(content_types):
            for c in crates_with_contents[idx]:
                f.write(f"\t(caja-en-sala {c} deposito)\n")
                f.write(f"\t(contenido-en-caja {content} {c})\n") # 

        for i in range(1, options.persons + 1):
            # Las personas se asignan a salas que no sean el deposito
            f.write(f"\t(persona-en-sala persona{i} {random.choice(salas[1:])})\n")
        f.write(")\n")

        # --- METAS ---
        f.write("(:goal (and\n")
        for p_idx in range(options.persons):
            for c_idx in range(len(content_types)):
                if need[p_idx][c_idx]:
                    f.write(f"\t(persona-con-contenido persona{p_idx+1} {content_types[c_idx]})\n")
        f.write("))\n)\n")

if __name__ == '__main__':
    main()