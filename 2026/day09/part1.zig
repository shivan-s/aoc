// I get a leaked error message but I still get an answer.
const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");

const Allocator = std.heap.SafeAllocator;
const HashMap = std.StringHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

pub fn solve(data: []const u8, allocator: std.mem.Allocator) !u32 {
    var lines = std.mem.tokenizeScalar(u8, data, '\n');
    var field: ArrayList(ArrayList(u8)) = .empty;
    defer field.deinit(allocator);
    while (lines.next()) |l| {
        var line: ArrayList(u8) = .empty;
        defer line.deinit(allocator);
        for (l) |c| try line.append(allocator, c);
        try field.append(allocator, line);
    }
    var y: usize = 0;
    while (true) {
    var x: usize = 0;
        for (field.items[y], 0..) {}
        if (y == 0 and x == 0) field.items[x].items[y] = 'F';
        if (y == field.items.len - 1 and x == 0) field.items[x].items[y] = 'L';
        if (y == field.items.len - 1 and x == 0) field.items[x].items[y] = 'L';

        if (y >= field.items.len) y = 0;
        if (x >= field.items[0].items.len) x = 0;
    }

    const ans: u32 = @intCast(field.items.len);
    return ans;
}

pub fn main() !void {
    var sa = Allocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();
    const ans = try solve(data_file, allocator);
    print("{s}\n", .{ans});
}

test "aoc" {
    var sa = Allocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();
    const ans: u32 = 290521;
    const trying = try solve(sample_file, allocator);
    try std.testing.expect(trying == ans);
}
