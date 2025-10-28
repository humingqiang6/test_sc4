const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f64 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр структуры точки
    const point = Point{ .x = 3.5, .y = 4.2 };
    
    // Выводим информацию о точке
    point.print();
    
    // Выводим расстояние до начала координат
    std.debug.print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    // Сохраняем информацию о точке в файл
    const file_name = "point_info_" ++ std.fmt.comptimePrint("{}.txt", .{@intFromPtr(&point)}) ++ ".txt";
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    try file.writeAll("Point coordinates:\n");
    try file.writeAll(try std.fmt.allocPrint(allocator, "x: {d}\n", .{point.x}));
    try file.writeAll(try std.fmt.allocPrint(allocator, "y: {d}\n", .{point.y}));
    try file.writeAll(try std.fmt.allocPrint(allocator, "Distance from origin: {d}\n", .{point.distanceFromOrigin()}));
    
    std.debug.print("Point information saved to file: {s}\n", .{file_name});
}