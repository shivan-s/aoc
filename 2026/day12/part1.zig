const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file = @embedFile("./sample.txt");

const Allocator = std.mem.Allocator;
const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;
const assert = std.debug.assert;

const Room = struct {
    recursive: ArrayList([]const u8),
    mundane: ArrayList([]const u8),

    fn init() Room {
        return Room{
            .mundane = ArrayList([]const u8).empty,
            .recursive = ArrayList([]const u8).empty,
        };
    }

    fn deinit(self: *Room, gpa: Allocator) void {
        self.*.mundane.deinit(gpa);
        self.*.recursive.deinit(gpa);
    }
};

pub fn solve(allocator: Allocator, data: []const u8) !i64 {
    var lines_it = std.mem.tokenizeScalar(u8, data, '\n');
    var lines: ArrayList(ArrayList([]const u8)) = .empty;
    defer {
        for (lines.items) |*e| e.deinit(allocator);
        lines.deinit(allocator);
    }
    while (lines_it.next()) |s| {
        var line_it = std.mem.tokenizeScalar(u8, s, ' ');
        var line: ArrayList([]const u8) = .empty;
        while (line_it.next()) |l| {
            try line.append(allocator, l);
        }
        try lines.append(allocator, line);
    }
    var rooms: HashMap(u8, Room) = .init(allocator);
    defer {
        var it = rooms.valueIterator();
        while (it.next()) |r| r.*.deinit(allocator);
        rooms.deinit();
    }
    var current_room: u8 = undefined;
    for (lines.items) |line| {
        if (line.items.len > 1) {
            current_room = line.items[1][1];
            const room = rooms.get(current_room);
            if (room == null) {
                try rooms.put(current_room, Room.init());
                continue;
            }
        }
        const room = rooms.get(current_room);
        assert(room != null);
        const plan = line.items[0];
        if (is_mundane(plan)) {
            var m = room.?.mundane;
            try m.append(allocator, line.items[0]);
        } else {
            var r = room.?.recursive;
            try r.append(allocator, line.items[0]);
        }
    }
    const room_t = rooms.get('T').?;
    print("{d}\n", .{room_t.recursive.items.len});
    for (room_t.recursive.items) |c| {
        print("{s}\n", .{c});
    }
    const ans = 0;
    return ans;
}

pub fn is_mundane(arr: []const u8) bool {
    var result = false;
    for (arr) |c| {
        if (c == '#') {
            result = true;
            break;
        }
        if (c == '.') {
            result = true;
            break;
        }
    }
    return result;
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const ans = try solve(allocator, data_file);
    print("{d}\n", .{ans});
}

test "aoc" {
    const allocator = std.testing.allocator;
    const ans: i64 = 19472200;
    const trying = try solve(allocator, sample_file);
    try std.testing.expect(trying == ans);
}
