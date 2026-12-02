const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");
const sample_file_1 = @embedFile("./sample1.txt");
const sample_file_2 = @embedFile("./sample2.txt");
const sample_file_3 = @embedFile("./sample3.txt");

const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

pub fn solve(data: []const u8) !u32 {
    var it = std.mem.tokenizeScalar(u8, data, '\n');
    // We only care about the first line
    const str = it.next().?;

    const pattern = [_]u8{ 'r', 'o', 'y', 'g', 'b', 'v' };
    var pattern_idx: usize = 0;
    var journey: u32 = 0;
    for (str) |c| {
        pattern_idx += 1;
        if (pattern_idx > pattern.len - 1) pattern_idx = 0;
        journey += 1;
        while (pattern[pattern_idx] != c) {
            pattern_idx += 1;
            if (pattern_idx > pattern.len - 1) pattern_idx = 0;
            journey += 1;
        }
    }
    print("{d}\n", .{journey});
    return journey;
}

pub fn main() !void {
    const ans = solve(data_file);
    print("{any}\n", .{ans});
}

test "working" {
    const ans = 16;
    try std.testing.expect(try solve(sample_file) == ans);
}

test "working 1" {
    const ans = 11;
    try std.testing.expect(try solve(sample_file_1) == ans);
}

test "working 2" {
    const ans = 30;
    try std.testing.expect(try solve(sample_file_2) == ans);
}
test "working 3" {
    const ans = 35;
    try std.testing.expect(try solve(sample_file_3) == ans);
}
