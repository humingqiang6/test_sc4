// Rust Ownership Demo
// This program demonstrates the core concepts of Rust ownership:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. There can only be one owner at a time

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Ownership is moved from s1 to s2
    let s2 = s1;
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After move, s1 is no longer valid\n");

    // Example 2: Function ownership transfer
    println!("2. Function ownership transfer:");
    let s3 = String::from("world");
    println!("s3 before function call = {}", s3);
    
    take_ownership(s3);
    // s3 is no longer valid here after being passed to the function
    // println!("s3 after function call = {}", s3); // This would cause a compile error!
    
    let x = 5; // i32 is Copy type, so it behaves differently
    println!("x before function call = {}", x);
    make_copy(x);
    println!("x after function call = {} (still valid)\n", x);

    // Example 3: Returning ownership
    println!("3. Returning ownership:");
    let s4 = String::from("hello");
    println!("s4 before function = {}", s4);
    let s5 = take_and_return_ownership(s4);
    // s4 is no longer valid here
    println!("s5 after function = {}", s5);
    println!("s4 is no longer valid after being moved\n");

    // Example 4: Borrowing (reference)
    println!("4. Borrowing (references):");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6);
    println!("The length of '{}' is {}.\n", s6, len);

    // Example 5: Mutable borrowing
    println!("5. Mutable borrowing:");
    let mut s7 = String::from("Hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7);
    println!("After modification: {}\n", s7);

    // Example 6: Multiple immutable references or one mutable reference
    println!("6. Reference rules:");
    let mut s8 = String::from("Multiple");
    let r1 = &s8; // immutable reference
    let r2 = &s8; // immutable reference
    println!("r1: {}", r1);
    println!("r2: {}", r2);
    
    // This would cause an error:
    // let r3 = &mut s8; // mutable reference
    
    // But this works (after immutable references are done):
    let r3 = &mut s8;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string '{}' was moved into this function and will be freed when the function ends.", some_string);
} // some_string goes out of scope and `drop` is called

// Function that works with a Copy type (like i32)
fn make_copy(some_integer: i32) {
    println!("The integer {} was copied (not moved) into this function.", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function that takes ownership and returns it
fn take_and_return_ownership(a_string: String) -> String {
    println!("Received string: {}", a_string);
    a_string // Return ownership to the caller
}

// Function that borrows (takes a reference to) a String
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference to a String, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that takes a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!");
}