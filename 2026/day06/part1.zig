const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file_1 = @embedFile("./sample1.txt");

const HashMap = std.StringHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

pub fn solve(data: []const u8) !u32 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();

    var lines = std.mem.tokenizeScalar(u8, data, '\n');

    // Build map of grid
    var map = HashMap(*HashMap(bool)).init(allocator);
    defer map.deinit();
    while (lines.next()) |line| {
        var connects = std.mem.tokenizeScalar(u8, line, '-');
        const first = connects.next().?;
        var seconds_it = std.mem.tokenizeScalar(u8, connects.next().?, ',');
        if (map.get(first) == null) {
            const child_map = try allocator.create(HashMap(bool));
            child_map.* = HashMap(bool).init(allocator);
            defer child_map.deinit();
            try map.put(first, child_map);
        }
        while (seconds_it.next()) |v| {
            if (map.get(first).?.get(v) == null) {
                try map.get(first).?.put(v, true);
            }
            if (map.get(v) == null) {
                const child_map_2 = try allocator.create(HashMap(bool));
                child_map_2.* = HashMap(bool).init(allocator);
                defer child_map_2.deinit();
                try child_map_2.put(first, true);
                try map.put(v, child_map_2);
            }
        }
    }
    // Find corners
    var map_it = map.iterator();
    while (map_it.next()) |entry| {
        print("{s}", .{entry.key_ptr.*});
        var values_it = entry.value_ptr.*.keyIterator();
        while (values_it.next()) |child_entry| {
            print("{any}", .{child_entry});
        }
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
