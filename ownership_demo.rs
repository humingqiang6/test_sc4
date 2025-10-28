// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移
    
    let x = 5;
    make_copy(x);  // 对于Copy类型的值，会进行复制而非移动
    println!("x is still available: {}", x);  // 这行可以正常执行

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，函数返回值的所有权转移给s6
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);  // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用演示（注释掉以避免编译错误）
    // let reference_to_nothing = dangle();  // 这会导致编译错误
    let working_reference = no_dangle();
    println!("Working reference: {}", working_reference);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
} // some_string在此处离开作用域，其值被丢弃

// 对于Copy类型的值，会进行复制而不是移动
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
} // some_integer在此处离开作用域，但因为i32实现了Copy，所以没有被丢弃

// 函数返回值的所有权转移
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回some_string的所有权
}

// 函数接收一个String的所有权并返回其所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string
}

// 使用引用（借用）而不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // s是引用，不拥有所有权，所以不会在函数结束时被丢弃
}

// 使用可变引用修改值
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 演示悬垂引用问题（修复版）
fn no_dangle() -> String {
    let s = String::from("hello");
    s  // 返回String的所有权，而不是返回悬垂引用
}

// 这个函数会产生悬垂引用错误（已注释）
/*
fn dangle() -> &String {
    let s = String::from("hello");
    &s  // 尝试返回指向s的引用，但s在函数结束时会被丢弃
}
*/