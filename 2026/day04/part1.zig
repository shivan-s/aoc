const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file_1 = @embedFile("./sample1.txt");

const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

pub fn solve(data: []const u8) !u32 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();

    var sum: u32 = 0;
    var it = std.mem.tokenizeScalar(u8, data, '\n');
    while (it.next()) |line| {
        var map = HashMap(u8, usize).init(allocator);
        defer map.deinit();
        for (line) |c| {
            _ = try map.getOrPut(c);
        }
        if (map.count() == 1) {
            sum += 1;
        }
        const EMPTY = "?"[0];
        if (map.count() == 2 and map.get(EMPTY).? > 0) {
            sum += 1;
        }
        if (map.count() > 2) {
            for (line, 0..) |_, i| {
                const instructions = line[0..(i + 1)];
                var test_str: ArrayList(u8) = .empty;
                defer test_str.deinit(allocator);
                while (test_str.items.len < line.len) {
                    for (instructions) |c| try test_str.append(allocator, c);
                }
                if (std.mem.eql(u8, test_str.items[0..(line.len)], line)) {
                    print("Match\n", .{});
                    print("Line: {any}\n", .{line});
                    print("Instructions: {any}\n", .{instructions});
                    sum += @intCast(instructions.len);
                    break;
                }
            }
        }
    }
    print("{any}\n", .{sum});
    return sum;
}

pub fn main() !void {
    const ans = solve(data_file);
    print("{any}\n", .{ans});
}

test "case 1" {
    const ans = 16;
    try std.testing.expect(try solve(sample_file_1) == ans);
}
