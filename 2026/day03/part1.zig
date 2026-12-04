const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file_1 = @embedFile("./sample1.txt");
const sample_file_2 = @embedFile("./sample2.txt");
const sample_file_3 = @embedFile("./sample3.txt");
const sample_file_4 = @embedFile("./sample4.txt");
const sample_file_5 = @embedFile("./sample5.txt");
const sample_file_6 = @embedFile("./sample6.txt");
const sample_file_7 = @embedFile("./sample7.txt");

const ArrayList = std.ArrayList;

const print = std.debug.print;

const TREE = "#"[0];
const EMPTY = "."[0];

const Tree = struct {
    x: u8,
    y: u8,
};

pub fn solve(data: []const u8) !u32 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();

    var tree: ArrayList([]const u8) = .empty;
    tree.deinit(allocator);
    var x: usize = 0;
    var it = std.mem.tokenizeScalar(u8, data, '\n');
    while (it.next()) |line| {
        for (line, 0..) |c, y| {
            if (c == TREE) {
                print("{}\n", .{x});
                print("{}\n", .{y});
                print("{}\n", .{c});
            }
        }
        x += 1;
    }
    return 1;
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
