import random
import time
import os

def main():
    # Crear un vector (lista en Python) y añadir elementos
    vector = []
    vector.append("Elemento 1")
    vector.append("Elemento 2")
    vector.append("Elemento 3")
    vector.append("Elemento 4")
    vector.append("Elemento 5")

    # Mostrar los elementos del vector
    print("Elementos del vector:")
    for i, elemento in enumerate(vector):
        print(f"{i}: {elemento}")

    # Generar un nombre de archivo aleatorio basado en timestamp y número aleatorio
    timestamp = int(time.time())
    random_num = random.randint(1000, 9999)
    filename = f"vector_output_{timestamp}_{random_num}.txt"

    # Guardar el vector en el archivo
    with open(filename, 'w') as file:
        file.write("Elementos del vector:\n")
        for i, elemento in enumerate(vector):
            file.write(f"{i}: {elemento}\n")

    print(f"Vector guardado en el archivo: {filename}")

if __name__ == "__main__":
    main()