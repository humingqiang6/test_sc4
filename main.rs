use std::fs::File;
use std::io::Write;
use rand::Rng;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut vector = Vec::new();
    vector.push("Elemento 1");
    vector.push("Elemento 2");
    vector.push("Elemento 3");
    vector.push("Elemento 4");
    vector.push("Elemento 5");

    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (i, elemento) in vector.iter().enumerate() {
        println!("{}: {}", i, elemento);
    }

    // Generar un nombre de archivo aleatorio basado en timestamp y número aleatorio
    let timestamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Error al obtener timestamp")
        .as_secs();
    let mut rng = rand::thread_rng();
    let random_num: u32 = rng.gen();
    let filename = format!("vector_output_{}_{}.txt", timestamp, random_num);

    // Guardar el vector en el archivo
    let mut file = File::create(&filename).expect("No se pudo crear el archivo");
    
    writeln!(file, "Elementos del vector:").expect("No se pudo escribir en el archivo");
    for (i, elemento) in vector.iter().enumerate() {
        writeln!(file, "{}: {}", i, elemento).expect("No se pudo escribir en el archivo");
    }

    println!("Vector guardado en el archivo: {}", filename);
}