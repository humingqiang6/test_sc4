// Rust Ownership Examples
// Demonstrates various ownership concepts in Rust

fn main() {
    println!("=== Rust Ownership Examples ===\n");

    // Example 1: Move semantics
    println!("1. Move semantics:");
    let original_string = String::from("Hello");
    let moved_string = original_string;  // Ownership moved to moved_string
    // println!("{}", original_string); // This would cause a compile error
    println!("Moved string: {}", moved_string);
    println!("Original string is no longer valid after move\n");

    // Example 2: Clone vs Move
    println!("2. Clone vs Move:");
    let str1 = String::from("World");
    let str2 = str1.clone();  // Deep copy - both are valid
    println!("str1: {}", str1);
    println!("str2: {}", str2);
    println!("Both strings are valid after cloning\n");

    // Example 3: Ownership with functions
    println!("3. Ownership transfer to functions:");
    let data = String::from("Owned data");
    process_data(data);  // Ownership transferred to function
    // println!("{}", data); // This would cause a compile error
    println!("Data is no longer valid after being passed to function\n");

    // Example 4: Functions returning ownership
    println!("4. Functions returning ownership:");
    let original = String::from("Original");
    println!("Before function call: {}", original);
    let returned = return_ownership(original);  // Ownership returned
    // println!("After function call: {}", original); // original is invalid
    println!("Value returned from function: {}", returned);
    println!();

    // Example 5: References and borrowing
    println!("5. References and borrowing:");
    let content = String::from("Borrowed content");
    let length = get_length(&content);  // Borrowing (not taking ownership)
    println!("Content: '{}', Length: {}", content, length);
    println!("Original content still valid after borrowing\n");

    // Example 6: Mutable references
    println!("6. Mutable references:");
    let mut text = String::from("Mutable");
    println!("Before mutation: {}", text);
    add_exclamation(&mut text);  // Mutable borrowing
    println!("After mutation: {}", text);
    println!();

    // Example 7: Multiple immutable references
    println!("7. Multiple immutable references:");
    let shared_data = String::from("Shared");
    let ref1 = &shared_data;
    let ref2 = &shared_data;
    println!("ref1: {}", ref1);
    println!("ref2: {}", ref2);
    println!("Multiple immutable references allowed simultaneously\n");

    // Example 8: Single mutable reference
    println!("8. Single mutable reference:");
    let mut shared_data = String::from("Mutable shared");
    let mutable_ref = &mut shared_data;
    println!("mutable_ref: {}", mutable_ref);
    println!("Only one mutable reference allowed at a time\n");

    // Example 9: Copy types vs Move types
    println!("9. Copy types vs Move types:");
    let x = 5;  // i32 implements Copy
    let y = x;  // x is copied, not moved
    println!("x: {}, y: {} (both valid for Copy types)", x, y);
    
    let s1 = String::from("Move type");
    let s2 = s1;  // s1 is moved to s2
    // println!("s1: {}", s1); // This would cause a compile error
    println!("s2: {} (s1 moved to s2 for non-Copy types)", s2);
}

// Function that takes ownership of a String
fn process_data(data: String) {
    println!("Processing: {}", data);
    // data is dropped when this function ends
}

// Function that returns ownership
fn return_ownership(input: String) -> String {
    println!("Processing input in function: {}", input);
    input  // Return ownership back to caller
}

// Function that borrows (takes reference to) a String
fn get_length(s: &String) -> usize {
    s.len()  // Does not take ownership
}

// Function that takes a mutable reference
fn add_exclamation(s: &mut String) {
    s.push_str("!");
}