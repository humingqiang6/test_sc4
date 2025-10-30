const std = @import("std");
const print = std.debug.print;
const rand = std.crypto.random;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

fn randomString(size: usize) [20:0]u8 {
    var result: [20:0]u8 = undefined;
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    
    var i: usize = 0;
    while (i < size) : (i += 1) {
        result[i] = chars[rand.intRangeAtMost(usize, 0, chars.len - 1)];
    }
    result[size] = 0; // null terminator
    
    return result;
}

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
    
    // Сохраняем информацию о точке в файл
    var buffer: [50]u8 = undefined;
    const random_part = randomString(10);
    const file_name = try std.fmt.bufPrint(&buffer, "point_data_{}.txt", .{std.fmt.fmtSliceHexLower(random_part[0..10])});
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll("Point coordinates:\n");
    try file.writeAll("x: ");
    try file.writer().print("{d}\n", .{point.x});
    try file.writeAll("y: ");
    try file.writer().print("{d}\n", .{point.y});
    
    print("Point data saved to file: {s}\n", .{file_name});
}