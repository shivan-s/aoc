const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file_1 = @embedFile("./sample1.txt");
const sample_file_2 = @embedFile("./sample2.txt");
const sample_file_3 = @embedFile("./sample3.txt");
const sample_file_4 = @embedFile("./sample4.txt");
const sample_file_5 = @embedFile("./sample5.txt");
const sample_file_6 = @embedFile("./sample6.txt");
const sample_file_7 = @embedFile("./sample7.txt");
const sample_file_8 = @embedFile("./sample8.txt");
const sample_file_9 = @embedFile("./sample9.txt");
const sample_file_10 = @embedFile("./sample10.txt");

const ArrayList = std.ArrayList;

const print = std.debug.print;

const TREE = "#"[0];

pub fn solve(data: []const u8) !u32 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();

    var lines = std.mem.tokenizeScalar(u8, data, '\n');
    var field: ArrayList([]const u8) = .empty;
    defer field.deinit(allocator);
    while (lines.next()) |line| {
        try field.append(allocator, line);
    }
    var squares: u32 = 0;
    for (field.items, 0..) |line, y| {
        for (line, 0..) |point, x| {
            if (point == TREE) {
                var n: usize = 1;
                while ((y + n) < field.items.len and (x + n) < line.len) : (n += 1) {
                    if (field.items[y][x + n] == TREE and field.items[y + n][x] == TREE and field.items[y + n][x + n] == TREE) squares += 1;
                }
            }
        }
    }
    print("{d}\n", .{squares});
    return squares;
}

pub fn main() !void {
    const ans = solve(data_file);
    print("{any}\n", .{ans});
}

test "case 1" {
    const ans = 1;
    try std.testing.expect(try solve(sample_file_1) == ans);
}

test "case 2" {
    const ans = 1;
    try std.testing.expect(try solve(sample_file_2) == ans);
}

test "case 3" {
    const ans = 1;
    try std.testing.expect(try solve(sample_file_3) == ans);
}

test "case 4" {
    const ans = 1;
    try std.testing.expect(try solve(sample_file_4) == ans);
}

test "case 5" {
    const ans = 2;
    try std.testing.expect(try solve(sample_file_5) == ans);
}

test "case 6" {
    const ans = 2;
    try std.testing.expect(try solve(sample_file_6) == ans);
}

test "case 7" {
    const ans = 2;
    try std.testing.expect(try solve(sample_file_7) == ans);
}

test "case 8" {
    const ans = 2;
    try std.testing.expect(try solve(sample_file_8) == ans);
}

test "case 9" {
    const ans = 5;
    try std.testing.expect(try solve(sample_file_9) == ans);
}

test "case 10" {
    const ans = 30;
    try std.testing.expect(try solve(sample_file_10) == ans);
}
