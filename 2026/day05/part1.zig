const std = @import("std");

const data_file = @embedFile("./data.txt");
const sample_file_1 = @embedFile("./sample1.txt");

const HashMap = std.AutoHashMap;
const ArrayList = std.ArrayList;

const print = std.debug.print;

pub fn decToOct(n: u32) u32 {
    if (n < 8) return n;
    var i: u32 = 0;
    while (std.math.pow(u32, 8, i) < n) : (i += 1) {
        continue;
    }
    const max_exp = i - 1;
    var result: u32 = 0;

    var j: u32 = max_exp;
    var r: u32 = n;
    while (j >= 0) : (j -= 1) {
        if (j == 0) {
            result = result + r;
            break;
        }
        const e = std.math.pow(u32, 8, j);
        const k: f32 = @floatFromInt(r / e);
        const m: u32 = @floor(k);
        result = result + m * std.math.pow(u32, 10, j);
        r = r - e * m;
    }
    return result;
}

pub fn solve(data: []const u8) !u32 {
    var sa = std.heap.SafeAllocator.init(std.heap.page_allocator, .{});
    defer _ = sa.deinit();
    const allocator = sa.allocator();

    var str = std.mem.tokenizeScalar(u8, data, '\n');
    const line = str.next().?;
    var it = std.mem.tokenizeScalar(u8, line, ' ');

    var instructions: ArrayList([]const u8) = .empty;
    defer instructions.deinit(allocator);

    while (it.next()) |token| {
        try instructions.append(allocator, token);
    }

    var set: ArrayList([3][]const u8) = .empty;
    defer set.deinit(allocator);
    for (instructions.items) |a| {
        for (instructions.items) |b| {
            for (instructions.items) |c| {
                try set.append(allocator, [3][]const u8{ a, b, c });
            }
        }
    }

    const OCT = "[oct]";
    const BKSP = "[bksp]";
    const MUL = "*"[0];
    const DIV = "/"[0];
    const MOV = "-"[0];
    var possiblities = HashMap(u32, bool).init(allocator);
    defer possiblities.deinit();
    for (set.items[0..], 0..) |jobs, job_id| {
        var result: u32 = 0;
        print("{d}: ", .{job_id});
        for (jobs) |job| {
            print("{s}", .{job});
            if (std.mem.eql(u8, BKSP, job)) {
                if (result == 0) continue;
                if (result > 10) {
                    var buf: [100]u8 = undefined;
                    const s = try std.mem.print(&buf, "{d}", .{result});
                    result = try std.fmt.parseInt(u32, s[0..(s.len - 1)], 10);
                    continue;
                }
                result = 0;
                continue;
            }
            if (std.mem.eql(u8, OCT, job)) {
                result = decToOct(result);
                continue;
            }
            if (job[1] == MUL) {
                const n = try std.fmt.parseInt(u32, job[2..3], 10);
                result = result * n;
                continue;
            }
            if (job[1] == DIV) {
                const n = try std.fmt.parseInt(u32, job[2..3], 10);
                if (n == 0) continue;
                const div: f32 = @floatFromInt(result / n);
                result = @floor(div);
                continue;
            }
            if (job[2] == MOV) {
                var buf: [100]u8 = undefined;
                const s = try std.mem.print(&buf, "{d}", .{result});
                std.mem.replaceScalar(u8, s, job[1], job[4]);
                result = try std.fmt.parseInt(u32, s, 10);
                continue;
            }
            // Deal with numbers
            const n = try std.fmt.parseInt(u32, job[1..2], 10);
            if (result == 0) result = n else {
                var buf: [100]u8 = undefined;
                const s = try std.mem.print(&buf, "{d}", .{result});
                var new_s: ArrayList(u8) = .empty;
                defer new_s.deinit(allocator);
                for (s) |c| try new_s.append(allocator, c);
                try new_s.append(allocator, job[1]);
                result = try std.fmt.parseInt(u32, new_s.items, 10);
            }
        }
        print(" - {d}\n", .{result});
        if (possiblities.get(result) == null) {
            try possiblities.put(result, true);
        }
    }
    var sum: u32 = 0;
    var possiblities_iterator = possiblities.keyIterator();
    while (possiblities_iterator.next()) |entry| {
        sum += entry.*;
    }
    print("{d}\n", .{sum});
    return sum;
}

pub fn main() !void {
    const ans = solve(data_file);
    print("{any}\n", .{ans});
}

test "test decToOct 1" {
    const cases = [_][2]u32{
        [2]u32{ 123, 173 },
        [2]u32{ 173, 255 },
        [2]u32{ 0, 0 },
        [2]u32{ 1, 1 },
        [2]u32{ 7, 7 },
        [2]u32{ 8, 8 },
        [2]u32{ 10, 12 },
    };
    for (cases) |entry| {
        try std.testing.expect(decToOct(entry[0]) == entry[1]);
    }
}

test "aoc" {
    const ans = 4268;
    try std.testing.expect(try solve(sample_file_1) == ans);
}
