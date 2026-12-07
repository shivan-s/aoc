const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file_11 = @embedFile("./sample11.txt");
const sample_file_12 = @embedFile("./sample12.txt");
const sample_file_13 = @embedFile("./sample13.txt");
const sample_file_14 = @embedFile("./sample14.txt");
const sample_file_15 = @embedFile("./sample15.txt");
const sample_file_16 = @embedFile("./sample16.txt");
const sample_file_17 = @embedFile("./sample17.txt");
const sample_file_18 = @embedFile("./sample18.txt");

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
                    var r: usize = n;
                    while (false)
                    if (field.items[y][x + n] == TREE and field.items[y + n][x] == TREE and field.items[y + n][x + n] == TREE) squares += 1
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
    try std.testing.expect(try solve(sample_file_11) == ans);
}

test "case 2" {
    const ans = 1;
    try std.testing.expect(try solve(sample_file_12) == ans);
}

test "case 3" {
    const ans = 1;
    try std.testing.expect(try solve(sample_file_13) == ans);
}

test "case 4" {
    const ans = 1;
    try std.testing.expect(try solve(sample_file_14) == ans);
}

test "case 5" {
    const ans = 6;
    try std.testing.expect(try solve(sample_file_15) == ans);
}

test "case 6" {
    const ans = 6;
    try std.testing.expect(try solve(sample_file_16) == ans);
}

test "case 7" {
    const ans = 5;
    try std.testing.expect(try solve(sample_file_17) == ans);
}

test "case 8" {
    const ans = 196;
    try std.testing.expect(try solve(sample_file_18) == ans);
}
