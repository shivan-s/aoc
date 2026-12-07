const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");

const HashMap = std.StringHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

pub fn seek(s: []const u8, map: *const HashMap([4][]const u8)) ![2]i32 {
    print("{s}\n", .{s});
    const values = map.*.get(s).?;
    const instruction = values[0];
    const AT = "at";
    if (std.mem.eql(u8, instruction, AT)) {
        print("at\n", .{});
        var coords_it = std.mem.tokenizeScalar(u8, values[1], ',');
        var coords = [2]i32{ 0, 0 };
        var i: usize = 0;
        while (coords_it.next()) |n| : (i += 1) {
            coords[i] = try std.fmt.parseInt(i32, n, 10);
        }
        return coords;
    }
    const BETWEEN = "between";
    if (std.mem.eql(u8, instruction, BETWEEN)) {
        print("between\n", .{});
        const a = values[1];
        const b = values[3];
        const a_pos = try seek(a, map);
        const b_pos = try seek(b, map);
        var coords = [2]i32{ 0, 0 };
        coords[0] = @divTrunc(a_pos[0] + b_pos[0], 2);
        coords[1] = @divTrunc(a_pos[1] + b_pos[1], 2);
        return coords;
    }
    print("cmp\n", .{});
    const compare = values[2];
    const compare_coords = try seek(compare, map);
    var coords_it = std.mem.tokenizeScalar(u8, instruction, ',');
    var coords = [2]i32{ 0, 0 };
    var i: usize = 0;
    while (coords_it.next()) |n| : (i += 1) {
        coords[i] = try std.fmt.parseInt(i32, n, 10) + compare_coords[i];
    }
    return coords;
}

pub fn solve(data: []const u8) ![2]i32 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();

    var lines = std.mem.tokenizeScalar(u8, data, '\n');

    var map = HashMap([4][]const u8).init(allocator);
    while (lines.next()) |line| {
        var tokens_it = std.mem.tokenizeScalar(u8, line, ' ');
        var tokens = std.mem.zeroes([6][]const u8);
        var i: usize = 0;
        while (tokens_it.next()) |t| : (i += 1) {
            tokens[i] = t;
        }
        const element = tokens[0];
        const rest = tokens[2..].*;
        if (map.get(element) == null) {
            try map.put(element, rest);
        }
    }
    const ans = try seek("SHOVEL", &map);
    map.deinit();
    return ans;
}

pub fn main() !void {
    const ans = solve(data_file);
    print("{any}\n", .{ans});
}

test "aoc" {
    const ans = [2]i32{ 10185, 13797 };
    const trying = try solve(sample_file);
    try std.testing.expect(std.mem.eql(i32, &trying, &ans));
}
