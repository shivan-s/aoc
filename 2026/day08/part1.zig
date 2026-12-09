// I get a leaked error message but I still get an answer.
const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");

const Allocator = std.heap.SafeAllocator;
const HashMap = std.StringHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

const ParseResult = struct { seed: []const u8, start: u64, length: u64 };

pub fn parse(data: []const u8) !ParseResult {
    var lines = std.mem.tokenizeScalar(u8, data, '\n');
    const pre_seed = lines.next().?;
    var seed_it = std.mem.tokenizeScalar(u8, pre_seed, ' ');
    _ = seed_it.next();
    const seed = seed_it.next().?;

    const pre_start = lines.next().?;
    var start_it = std.mem.tokenizeScalar(u8, pre_start, ' ');
    _ = start_it.next();
    _ = start_it.next();
    const start = try std.fmt.parseInt(u64, start_it.next().?, 10);

    const pre_length = lines.next().?;
    var length_it = std.mem.tokenizeScalar(u8, pre_length, ' ');
    _ = length_it.next();
    _ = length_it.next();
    const length = try std.fmt.parseInt(u64, length_it.next().?, 10);
    return ParseResult{ .seed = seed, .start = start, .length = length };
}

pub fn solve(data: []const u8, allocator: std.mem.Allocator) ![]const u8 {
    const p = try parse(data);
    const seed = p.seed;
    const start = p.start;
    const length = p.length;
    print("Seed: {s}, Start: {d}, Length: {d}\n", .{ seed, start, length });

    const min_length = start + length;

    var pass_string: ArrayList(u8) = .empty;
    defer pass_string.deinit(allocator);
    for (seed) |c| try pass_string.append(allocator, c);
    var i: usize = 0;
    while (pass_string.items.len <= min_length) : (i += 1) {
        const end = 2 * i + 1;
        const sub = pass_string.items[i..end];
        var j: usize = sub.len - 1;
        while (j < sub.len) : (j -%= 1) try pass_string.append(allocator, sub[j]);
        print("{d}\n", .{i});
        print("{s}\n", .{sub});
        print("{s}\n", .{pass_string.items});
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
