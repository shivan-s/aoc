// I get a leaked error message but I still get an answer.
const std = @import("std");
const part1 = @import("part1.zig");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");

const Allocator = std.heap.SafeAllocator;
const HashMap = std.StringHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

pub fn solve(data: []const u8, allocator: std.mem.Allocator) ![]const u8 {
    const p = try part1.parse(data);
    const seed = p.seed;
    const start = p.start + 100_000_000_000_000;
    const length = p.length;
    print("Seed: {s}, Start: {d}, Length: {d}\n", .{ seed, start, length });

    const min_length = start + length;

    print("min: {d}\n", .{min_length});

    var pass_string: ArrayList(u8) = .empty;
    defer pass_string.deinit(allocator);
    for (seed) |c| try pass_string.append(allocator, c);
    var i: u64 = 0;
    while (pass_string.items.len <= min_length) : (i += 1) {
        const end = 2 * i + 1;
        const sub = pass_string.items[i..end];
        var j: u64 = sub.len - 1;
        while (j < sub.len) : (j -%= 1) {
            try pass_string.append(allocator, sub[j]);
        }
        // print("i: {d}\n", .{i});
        // print("{s}\n", .{sub});
        // print("{s}\n", .{pass_string.items});
    }
    const pass_string_result = try pass_string.toOwnedSlice(allocator);
    const ans = pass_string_result[start - 1 .. (start + length - 1)];
    print("{s}\n", .{ans});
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
    const ans = "dceacbed";
    const trying = try solve(sample_file, allocator);
    // defer allocator.free(trying);
    try std.testing.expect(std.mem.eql(u8, trying, ans));
}
