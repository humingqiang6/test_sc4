fn max(a: i32, b: i32) i32 {
    if (a > b) return a;
    return b;
}

pub fn main() void {
    const x = @import("std").out.writer().print;

    const a: i32 = 10;
    const b: i32 = 20;

    x("El máximo de {d} y {d} es {d}\n", .{ a, b, max(a, b) });
}