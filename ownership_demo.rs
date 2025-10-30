// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // 所有权从s1转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经被转移
    println!("s2 = {}", s2);

    // 2. 克隆（深拷贝）
    println!("\n=== 克隆（深拷贝） ===");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 创建s3的一个完整拷贝
    println!("s3 = {}, s4 = {}", s3, s4); // 两者都可以使用

    // 3. 函数参数的所有权
    println!("\n=== 函数参数的所有权 ===");
    let s5 = String::from("hello");
    take_ownership(s5); // s5的所有权转移到函数中
    // println!("{}", s5); // 这行会报错

    let x = 5;
    makes_copy(x); // x是Copy类型，值被复制而不是移动
    println!("x is still available: {}", x); // x仍然可用

    // 4. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s6 = gives_ownership(); // 函数返回所有权给s6
    let s7 = String::from("test");
    let s8 = takes_and_gives_back(s7); // 传入s7，函数返回所有权给s8
    println!("s6 = {}, s8 = {}", s6, s8);

    // 5. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s9, len); // s9仍然可用

    // 6. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s10 = String::from("hello");
    println!("Before change: {}", s10);
    change(&mut s10); // 传递可变引用
    println!("After change: {}", s10);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// Copy类型的值被复制，不会转移所有权
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但它是Copy类型，所以没有特别操作
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权转移给调用者
}

// 接收和返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权给调用者
}

// 使用引用（借用）计算长度
fn calculate_length(s: &String) -> usize {
    s.len() // 不获取所有权，只是借用
}

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}