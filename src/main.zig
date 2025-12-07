const std = @import("std");
const aoc = @import("aoc");

pub fn main() !void {
    var args = std.process.args();
    _ = args.next();

    const day: u8 = if (args.next()) |day_arg| std.fmt.parseInt(u8, day_arg, 10) catch aoc.SOLUTIONS.len - 1 else aoc.SOLUTIONS.len - 1;
    const part_two: bool = if (args.next()) |part_arg| (std.fmt.parseInt(u8, part_arg, 10) catch 1) > 0 else true;

    aoc.SOLUTIONS[day](part_two);
}
