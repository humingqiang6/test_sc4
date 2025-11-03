const std = @import("std");
const print = std.debug.print;

// Структура для хранения информации о точке
const Point = struct {
    x: f64,
    y: f64,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var filename_buffer: [20]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (filename_buffer) |*char| {
        char.* = alphabet[rand.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    const filename = try std.fmt.bufPrint(&filename_buffer, "{s}.dat", .{&filename_buffer});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeStruct(point);
    
    print("Point data saved to file: {s}\n", .{filename});
}