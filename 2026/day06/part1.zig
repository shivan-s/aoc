const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file_1 = @embedFile("./sample1.txt");

const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

pub fn solve(data: []const u8) !u32 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();

    var lines = std.mem.tokenizeScalar(u8, data, '\n');

    while (lines.next()) |line| {
        var connects = std.mem.tokenizeScalar(u8, line, '-');
        var first = connects.next().?[0];
        var seconds = std.mem.tokenizeScalar(u8, connects.next().?[0], ',');
    }

    const sum = 0;
    return sum;
}

pub fn main() !void {
    const ans = solve(data_file);
    print("{any}\n", .{ans});
}

test "aoc" {
    const ans = 6;
    try std.testing.expect(try solve(sample_file_1) == ans);
}
