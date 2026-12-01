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

fn part1(alloc: std.mem.Allocator, input: []const u8) !u64 {
    const lines = try readLines(alloc, input);
    defer alloc.free(lines);
    return lines.len;
}

fn part2(alloc: std.mem.Allocator, input: []const u8) !u64 {
    const lines = try readLines(alloc, input);
    defer alloc.free(lines);
    return lines.len;
}

pub fn main() !void {
    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();
    const alloc = gpa.allocator();
    const input = @embedFile("in");
    std.debug.print("part 1: {}\npart 2: {}\n", .{ try part1(alloc, input), try part2(alloc, input) });
}

test "part 1" {
    try std.testing.expectEqual(0, try part1(std.testing.allocator, @embedFile("ex")));
}

test "part 2" {
    try std.testing.expectEqual(0, try part2(std.testing.allocator, @embedFile("ex")));
}

test "readLines" {
    const lines = try readLines(std.testing.allocator, "a\r\nbb\n\nccc\n");
    defer std.testing.allocator.free(lines);
    try std.testing.expectEqual(3, lines.len);
    try std.testing.expectEqualStrings("a", lines[0]);
    try std.testing.expectEqualStrings("ccc", lines[2]);
}
