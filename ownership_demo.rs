// Rust Ownership Demo
// This file demonstrates the three key ownership rules in Rust:

fn main() {
    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("s1: {}", s1);  // This would cause a compile error!
    println!("s2: {}", s2);

    // Demonstrating ownership transfer with functions
    let s3 = String::from("world");
    let len = calculate_length(s3);  // s3 is moved into the function
    // println!("s3: {}", s3);  // This would cause a compile error!
    println!("Length: {}", len);

    // Using references to avoid taking ownership
    let s4 = String::from("Rust");
    let len2 = calculate_length_with_reference(&s4);  // s4 is borrowed
    println!("s4: {} (still available after function call)", s4);
    println!("Length: {}", len2);

    // Mutable references
    let mut s5 = String::from("Hello");
    println!("Before mutation: {}", s5);
    change_string(&mut s5);  // Pass mutable reference
    println!("After mutation: {}", s5);

    // Multiple mutable references are not allowed in the same scope
    // let r1 = &mut s5;
    // let r2 = &mut s5;  // This would cause a compile error
    // println!("{}, {}", r1, r2);

    // However, we can have multiple immutable references
    let r3 = &s5;
    let r4 = &s5;
    println!("Multiple immutable references: {}, {}", r3, r4);

    // But we can't have both mutable and immutable references in the same scope
    // let r5 = &mut s5;
    // let r6 = &s5;  // This would cause a compile error
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
    // s goes out of scope here and is dropped
}

// Function that takes a reference to avoid taking ownership
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()
    // s is a reference, so it doesn't get dropped when it goes out of scope
}

// Function that takes a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", World!");
}