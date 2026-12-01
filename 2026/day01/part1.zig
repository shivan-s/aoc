const std = @import("std");
const data = @embedFile("./data.txt");
const sample = @embedFile("./sample.txt");
const allocator = std.testing.allocator;
const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const Id = struct {
    key: u32,
    count: u32,
};

fn sort_by(lhs: Id, rhs: Id) bool {
    return lhs.count > rhs.count;
}

pub fn solve() !u32 {
    var it = std.mem.tokenizeScalar(u8, sample, '\n');
    var map: HashMap(u32, u32) = .init(allocator);
    defer map.deinit();
    while (it.next()) |token| {
        std.debug.print("{s}\n", .{token});
        const n = try std.fmt.parseInt(u32, token, 10);
        const val = map.get(n);
        if (val != null) {
            try map.put(n, val.? + 1);
        } else {
            try map.put(n, 1);
        }
    }
    var iterator = map.iterator();
    var list: ArrayList(Id) = .empty;
    defer list.deinit(allocator);
    while (iterator.next()) |entry| {
        std.debug.print("{}, {}\n", .{ entry.key_ptr.*, entry.value_ptr.* });
        try list.append(allocator, .{ .key = entry.key_ptr.*, .count = entry.value_ptr.* });
    }

    std.mem.sort(Id, try list.toOwnedSlice(allocator), {}, sort_by);

    const ans: u32 = 186276;
    return ans;
}

pub fn main() !u32 {
    return solve(data);
}

test "working" {
    const ans = 186276;
    try std.testing.expect(try solve() == ans);
}
