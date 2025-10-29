// Rust所有权概念演示
fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s1 = String::from("hello");  // s1拥有字符串的所有权
        println!("s1: {}", s1);
        
        let s2 = s1;  // s1的所有权转移到s2，s1不再有效
        // println!("s1: {}", s1);  // 这行会导致编译错误！
        println!("s2: {}", s2);
    }  // s2在这里离开作用域并被释放

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    takes_ownership(s3);  // s3的所有权转移到函数内部
    // println!("{}", s3);  // 这里s3不再有效

    let x = 5;
    makes_copy(x);  // x是Copy类型，值被复制而不是移动
    println!("x is still valid: {}", x);  // x仍然有效

    // 3. 返回值和所有权
    println!("\n=== 返回值和所有权 ===");
    let s4 = gives_ownership();  // 函数返回一个值，所有权转移给s4
    println!("s4: {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回给s6
    println!("s6: {}", s6);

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

    // 6. 悬垂引用示例（被编译器阻止）
    println!("\n=== 悬垂引用（编译错误） ===");
    println!("以下代码会导致编译错误，因此被注释掉了:");
    println!("// let reference_to_nothing = dangle(); // 编译错误");
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
} // some_string在这里离开作用域并被释放

// 函数进行复制（适用于Copy类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
} // some_integer在这里离开作用域，但i32实现了Copy，所以只是复制值

// 函数返回值，转移所有权
fn gives_ownership() -> String {
    String::from("hello from function")
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回字符串，转移所有权
}

// 使用引用（借用）而不是获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()
} // s是引用，不拥有数据的所有权，所以不会释放数据

// 使用可变引用修改数据
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// 演示悬垂引用问题（这段代码会导致编译错误，所以注释掉）
/*
fn dangle() -> &String {
    let s = String::from("hello");
    &s  // 尝试返回指向s的引用，但s在函数结束时离开作用域
}  // 这会导致悬垂引用，Rust编译器会阻止这种情况
*/