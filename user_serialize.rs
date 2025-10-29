use std::fs::File;
use std::io::Write;
use serde::{Serialize};
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Serialize)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        + ".json";

    // Сохраняем структуру в файл в формате JSON
    let json_data = serde_json::to_string_pretty(&user).unwrap();
    let mut file = File::create(&random_filename)?;
    file.write_all(json_data.as_bytes())?;

    println!("User data saved to file: {}", random_filename);
    Ok(())
}