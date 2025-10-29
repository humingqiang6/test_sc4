// Rust所有权概念演示
// 所有权是Rust的核心特性，用于管理内存安全

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权被移动到s2，s1不再有效
    
    // 注意：以下代码会报错，因为s1的所有权已被转移
    // println!("{}", s1); // 这行会编译错误
    
    println!("s2 = {}", s2); // 正确：s2拥有字符串的所有权

    // 2. 克隆示例
    println!("\n=== 克隆示例 ===");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 显式克隆，创建新的内存副本
    
    println!("s3 = {}, s4 = {}", s3, s4); // 两个变量都有效

    // 3. 函数所有权示例
    println!("\n=== 函数所有权示例 ===");
    let s5 = String::from("Rust");
    takes_ownership(s5); // s5的所有权被移动到函数内部
    // println!("{}", s5); // 错误：s5不再有效

    let x = 5;
    makes_copy(x); // x是Copy类型，值被复制而不是移动
    println!("x is still valid: {}", x); // 正确：x仍然有效

    // 4. 返回值和作用域
    println!("\n=== 返回值和作用域 ===");
    let s6 = gives_ownership(); // 函数返回所有权
    let s7 = String::from("ownership");
    let s8 = takes_and_gives_back(s7); // 传递所有权并返回
    println!("s6 = {}, s8 = {}", s6, s8);

    // 5. 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // 借用s9的引用
    println!("The length of '{}' is {}.", s9, len); // s9仍然有效

    // 6. 可变引用示例
    println!("\n=== 可变引用示例 ===");
    let mut s10 = String::from("hello");
    println!("Before change: {}", s10);
    change(&mut s10); // 传递可变引用
    println!("After change: {}", s10);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数进行复制（适用于Copy类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但它是Copy类型，所以不会影响原始值
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回所有权给调用者
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权
}

// 使用引用计算长度（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 不获取所有权，只是借用引用
}

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}