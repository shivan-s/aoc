const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");

const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const Id = struct {
    key: u32,
    count: u32,
};

fn sort_by(_: void, lhs: Id, rhs: Id) bool {
    return lhs.count < rhs.count;
}

pub fn solve(data: []const u8) !u64 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();
    var it = std.mem.tokenizeScalar(u8, data, '\n');
    var map = HashMap(u32, u32).init(allocator);
    defer map.deinit();
    while (it.next()) |token| {
        const n = try std.fmt.parseInt(u32, token, 10);
        const val = map.get(n);
        if (val != null) {
            try map.put(n, val.? + 1);
        } else {
            try map.put(n, 1);
        }
    }
    var iterator = map.iterator();
    var ids: ArrayList(Id) = .empty;
    defer ids.deinit(allocator);
    while (iterator.next()) |entry| {
        try ids.append(allocator, .{ .key = entry.key_ptr.*, .count = entry.value_ptr.* });
    }

    std.mem.sort(Id, ids.items, {}, sort_by);

    var ans: u64 = 1;
    for (ids.items[0..3]) |entry| {
        ans *= entry.key;
    }
    return ans;
}

pub fn main() !void {
    const print = std.debug.print;
    const ans = solve(data_file);
    print("{any}\n", .{ans});
}

test "working" {
    const ans = 193050;
    try std.testing.expect(try solve(sample_file) == ans);
}
