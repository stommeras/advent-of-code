const std = @import("std");

/// Splits input into lines and strips Windows \r. Skips empty lines. Free the result with alloc.free.
fn readLines(alloc: std.mem.Allocator, input: []const u8) ![][]const u8 {
    var list: std.ArrayList([]const u8) = .empty;
    errdefer list.deinit(alloc);
    var it = std.mem.tokenizeScalar(u8, input, '\n');
    while (it.next()) |raw| {
        try list.append(alloc, std.mem.trimEnd(u8, raw, "\r"));
    }
    return list.toOwnedSlice(alloc);
}

fn part1(alloc: std.mem.Allocator, input: []const u8) !i64 {
    const lines = try readLines(alloc, input);
    defer alloc.free(lines);
    const program: []const u8 = lines[0];
    const order: []const u8 = "roygbv";

    var current = order[0];
    var distance: i64 = 0;

    for (program) |c| {
        const current_index = std.mem.indexOfScalar(u8, order, current).?;
        const next_index = std.mem.indexOfScalar(u8, order, c).?;
        const step_distance: i64 = if (c == current)
            @as(i64, @intCast(order.len))
        else if (next_index >= current_index)
            @as(i64, @intCast(next_index - current_index))
        else
            @as(i64, @intCast(order.len - current_index + next_index));
        distance += step_distance;
        current = c;
    }

    return distance;
}

fn part2(alloc: std.mem.Allocator, input: []const u8) !i64 {
    const lines = try readLines(alloc, input);
    defer alloc.free(lines);
    const program: []const u8 = lines[0];
    const order: []const u8 = "roygbv";
    const optimal_order: []const u8 = "rvbgyo";
    var optimal_program: []u8 = try alloc.alloc(u8, program.len);
    defer alloc.free(optimal_program);

    var current = order[0];
    var distance: i64 = 0;

    var optimal_len: usize = 0;
    for (optimal_order) |color| {
        for (program) |c| {
            if (c == color) {
                optimal_program[optimal_len] = c;
                optimal_len += 1;
            }
        }
    }

    for (optimal_program[0..optimal_len]) |c| {
        const current_index = std.mem.indexOfScalar(u8, order, current).?;
        const next_index = std.mem.indexOfScalar(u8, order, c).?;
        const step_distance: i64 = if (c == current)
            @as(i64, @intCast(order.len))
        else if (next_index >= current_index)
            @as(i64, @intCast(next_index - current_index))
        else
            @as(i64, @intCast(order.len - current_index + next_index));
        distance += step_distance;
        current = c;
    }

    return distance;
}

pub fn main() !void {
    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();
    const alloc = gpa.allocator();
    const input = @embedFile("in");
    std.debug.print("part 1: {}\npart 2: {}\n", .{ try part1(alloc, input), try part2(alloc, input) });
}

test "part 1" {
    try std.testing.expectEqual(16, try part1(std.testing.allocator, @embedFile("ex")));
}

test "part 2" {
    try std.testing.expectEqual(32, try part2(std.testing.allocator, @embedFile("ex")));
}
