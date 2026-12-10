const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");

const Allocator = std.heap.SafeAllocator;
const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

const PATH = '.';
const CRYSTAL = '#';
const ROBOT = '@';
const SHELTER = 'S';

const Coord = struct {
    x: usize,
    y: usize,
};

pub fn walk(coord: Coord, distance: usize, section: [][]const u8, visited: HashMap(Coord, bool)) u32 {
    const top = Coord{ .x = coord.x, .y = coord.y - 1 };
    const bottom = Coord{ .x = coord.x, .y = coord.y + 1 };
    const left = Coord{ .x = coord.x - 1, .y = coord.y };
    const right = Coord{ .x = coord.x + 1, .y = coord.y };
    const next: Coord = undefined;
    if (top.y >= 0 and section[top.y][top.x] != CRYSTAL) next = top;
    if (bottom.y <= section.len - 1 and section[bottom.y][bottom.x] != CRYSTAL) next = bottom;
    if (left.x >= 0 and section[left.y][left.x] != CRYSTAL) next = left;
    if (right.x <= section[0].len - 1 and section[right.y][right.x] != CRYSTAL) next = right;
}

pub fn solve(data: []const u8) !u32 {
    var lines_it = std.mem.tokenizeScalar(u8, data, '\n');
    var sa = Allocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();
    var sections: HashMap(usize, ArrayList([]const u8)) = .init(allocator);
    defer sections.deinit();
    // var section_number: usize = 1;
    // Get fields into sections
    var lines: ArrayList([]const u8) = .empty;
    defer lines.deinit();
    while (lines_it.next()) |line| try lines.append(allocator, line);

    var ans: u32 = 0;
    for (lines.items, 0..) |line, y| {
        for (line, 0..) |c, x| {
            if (c == ROBOT) {
                var count_robots: usize = 0;
                for (line) |l| {
                    if (l == ROBOT) count_robots += 1;
                }
            }
        }
    }

    return ans;
}

pub fn main() !void {
    const ans = try solve(data_file);
    print("{s}\n", .{ans});
}

test "aoc" {
    const ans: u32 = 48384;
    const trying = try solve(sample_file);
    try std.testing.expect(trying == ans);
}
