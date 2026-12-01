const std = @import("std");

fn readLines(alloc: std.mem.Allocator, input: []const u8) ![][]const u8 {
    var list: std.ArrayList([]const u8) = .empty;
    errdefer list.deinit(alloc);
    var it = std.mem.tokenizeScalar(u8, input, '\n');
    while (it.next()) |raw| {
        try list.append(alloc, std.mem.trimEnd(u8, raw, "\r"));
    }
    return list.toOwnedSlice(alloc);
}

const Entry = struct { value: u32, count: usize };

fn moreCommon(_: void, a: Entry, b: Entry) bool {
    return a.count > b.count;
}

fn part1(alloc: std.mem.Allocator, input: []const u8) !u64 {
    const lines = try readLines(alloc, input);
    defer alloc.free(lines);
    var counts = std.AutoHashMap(u32, usize).init(alloc);
    defer counts.deinit();
    for (lines) |line| {
        const x = try std.fmt.parseInt(u32, line, 10);
        const entry = try counts.getOrPut(x);
        if (!entry.found_existing) entry.value_ptr.* = 0;
        entry.value_ptr.* += 1;
    }

    var entries: std.ArrayList(Entry) = .empty;
    defer entries.deinit(alloc);
    var it = counts.iterator();
    while (it.next()) |e| try entries.append(alloc, .{ .value = e.key_ptr.*, .count = e.value_ptr.* });
    std.mem.sort(Entry, entries.items, {}, moreCommon);

    var product: u64 = 1;
    for (entries.items[0..3]) |e| product *= e.value;
    return product;
}

fn lessCommon(_: void, a: Entry, b: Entry) bool {
    return a.count < b.count;
}

fn part2(alloc: std.mem.Allocator, input: []const u8) !u64 {
    const lines = try readLines(alloc, input);
    defer alloc.free(lines);
    var counts = std.AutoHashMap(u32, usize).init(alloc);
    defer counts.deinit();
    for (lines) |line| {
        const x = try std.fmt.parseInt(u32, line, 10);
        const entry = try counts.getOrPut(x);
        if (!entry.found_existing) entry.value_ptr.* = 0;
        entry.value_ptr.* += 1;
    }

    var entries: std.ArrayList(Entry) = .empty;
    defer entries.deinit(alloc);
    var it = counts.iterator();
    while (it.next()) |e| try entries.append(alloc, .{ .value = e.key_ptr.*, .count = e.value_ptr.* });
    std.mem.sort(Entry, entries.items, {}, lessCommon);

    var product: u64 = 1;
    for (entries.items[0..3]) |e| product *= e.value;
    return product;
}

pub fn main() !void {
    var gpa = std.heap.DebugAllocator(.{}){};
    defer _ = gpa.deinit();
    const alloc = gpa.allocator();
    const input = @embedFile("in");
    std.debug.print("part 1: {}\npart 2: {}\n", .{ try part1(alloc, input), try part2(alloc, input) });
}

test "part 1" {
    try std.testing.expectEqual(186276, try part1(std.testing.allocator, @embedFile("ex")));
}

test "part 2" {
    try std.testing.expectEqual(193050, try part2(std.testing.allocator, @embedFile("ex")));
}
