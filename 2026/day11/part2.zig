const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");

const Allocator = std.heap.SafeAllocator;
const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

const INIT: i64 = 2026;

pub fn solve(data: []const u8) !i64 {
    var lines_it = std.mem.tokenizeScalar(u8, data, '\n');
    var sa = Allocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();
    var ans = INIT;
    var lines: ArrayList(ArrayList([]const u8)) = .empty;
    lines.deinit(allocator);
    while (lines_it.next()) |s| {
        var line: ArrayList([]const u8) = .empty;
        defer line.deinit(allocator);
        var line_it = std.mem.tokenizeScalar(u8, s, ' ');
        while (line_it.next()) |t| {
            try line.append(allocator, t);
        }
        try lines.append(allocator, line.items);
    }

    var i = lines.len;
    while (i >= 0) : (i -= 1) {
        const line = lines[i];
    }
    // if (line.items.len > 5) {
    //     if (std.mem.eql(u8, line.items[7], ">")) {
    //         const n = try std.fmt.parseInt(i64, line.items[8], 10);
    //         if (ans <= n) continue;
    //     }
    //     if (std.mem.eql(u8, line.items[7], "<")) {
    //         const n = try std.fmt.parseInt(i64, line.items[8], 10);
    //         if (ans >= n) continue;
    //     }
    // }
    // if (std.mem.eql(u8, line.items[2], "acc")) {
    //     const n = try std.fmt.parseInt(i64, line.items[4], 10);
    //     ans = ans + n;
    // } else {
    //     const n = try std.fmt.parseInt(i64, line.items[2], 10);
    //     ans = n - ans;
    // }
    return ans;
}

pub fn main() !void {
    const ans = try solve(data_file);
    print("{d}\n", .{ans});
}

test "aoc" {
    const ans: i64 = 40;
    const trying = try solve(sample_file);
    try std.testing.expect(trying == ans);
}
