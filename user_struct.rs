use std::fs::File;
use std::io::Write;
use rand::Rng;

// Define the User struct with name and age fields
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Create a new User instance
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Generate a random filename
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.txt", rng.gen::<u32>());
    
    // Serialize and save the user data to the file
    let user_data = format!("Name: {}, Age: {}", user.name, user.age);
    
    let mut file = File::create(&random_filename).expect("Unable to create file");
    file.write_all(user_data.as_bytes()).expect("Unable to write to file");
    
    println!("User data saved to file: {}", random_filename);
    println!("User info: {:?}", user);
}