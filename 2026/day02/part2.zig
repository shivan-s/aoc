const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file_4 = @embedFile("./sample4.txt");
const sample_file_5 = @embedFile("./sample5.txt");
const sample_file_6 = @embedFile("./sample6.txt");
const sample_file_7 = @embedFile("./sample7.txt");

const ArrayList = std.ArrayList;

const print = std.debug.print;
const pattern = [_]u8{ 'r', 'o', 'y', 'g', 'b', 'v' };

pub fn journey(from: u8, to: u8) u32 {
    if (from == to) return @intCast(pattern.len);
    var i: usize = 0;
    for (pattern, 0..) |c, index| {
        if (c == from) {
            i = index;
        }
    }
    var n: u32 = 0;
    while (pattern[i] != to) {
        i += 1;
        n += 1;
        if (i > pattern.len - 1) i = 0;
    }
    return n;
}

pub fn solve(data: []const u8) !u32 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();

    var it = std.mem.tokenizeScalar(u8, data, '\n');
    // We only care about the first line
    const str = it.next().?;
    var new_str: ArrayList(u8) = .empty;
    for (str) |c| try new_str.append(allocator, c);
    defer new_str.deinit(allocator);

    print("{s}\n", .{new_str.items});

    const start = pattern[0];
    var idx: usize = 0;
    while (idx < new_str.items.len - 1) {
        // break early if first element is 'r'
        if (idx == 0 and new_str.items[idx] == start) {
            idx += 1;
        }
        //  first case needs 'r' as start point for comparison
        if (idx == 0) {
            var next = new_str.items[idx];
            var replace_idx: usize = idx;
            for (new_str.items, 0..) |c, index| {
                if (journey(start, c) > journey(start, next)) {
                    next = c;
                    replace_idx = index + idx;
                }
            }
            new_str.items[replace_idx] = new_str.items[idx];
            new_str.items[idx] = next;
            idx += 1;
        }
        // everything else
        if (idx > 0) {
            const nexts = new_str.items[idx..];
            if (nexts.len <= 0) break;
            const prev = new_str.items[idx - 1];
            var next = new_str.items[idx];
            var replace_idx: usize = idx;
            for (nexts, 0..) |c, index| {
                if (journey(prev, c) > journey(prev, next)) {
                    next = c;
                    replace_idx = index + idx;
                }
            }
            new_str.items[replace_idx] = new_str.items[idx];
            new_str.items[idx] = next;
            idx += 1;
        }
    }
    print("{s}\n", .{new_str.items});

    var pattern_idx: usize = 0;
    var distance: u32 = 0;
    for (new_str.items) |c| {
        pattern_idx += 1;
        if (pattern_idx > pattern.len - 1) pattern_idx = 0;
        distance += 1;
        while (pattern[pattern_idx] != c) {
            pattern_idx += 1;
            if (pattern_idx > pattern.len - 1) pattern_idx = 0;
            distance += 1;
        }
    }
    print("{d}\n", .{distance});
    return distance;
}

pub fn main() !void {
    const ans = solve(data_file);
    print("{any}\n", .{ans});
}

test "working 4" {
    const ans = 32;
    try std.testing.expect(try solve(sample_file_4) == ans);
}

test "working 5" {
    const ans = 33;
    try std.testing.expect(try solve(sample_file_5) == ans);
}

test "working 6" {
    const ans = 55;
    try std.testing.expect(try solve(sample_file_6) == ans);
}
test "working 7" {
    const ans = 103;
    try std.testing.expect(try solve(sample_file_7) == ans);
}
