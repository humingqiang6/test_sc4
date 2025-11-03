// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
pub fn main() void {
    const point = Point{
        .x = 3.14,
        .y = 2.71,
    };
    
    // Печать информации о точке
    std.debug.print("Point: x = {}, y = {}\n", .{ point.x, point.y });
}

const std = @import("std");