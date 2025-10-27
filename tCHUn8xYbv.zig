// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0, // по умолчанию z = 0 для 2D точек
};

// Пример использования структуры
pub fn main() void {
    // Создаем экземпляр точки
    const point = Point{
        .x = 3.5,
        .y = 7.2,
    };
    
    // Выводим информацию о точке
    std.debug.print("Point coordinates: x={}, y={}, z={}\n", .{point.x, point.y, point.z});
}

// Импортируем модуль для вывода
const std = @import("std");