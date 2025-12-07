//! By convention, root.zig is the root source file when making a library.
const std = @import("std");


pub fn secretEntrance(partTwo: bool) void {
    const dial_start = 50;
    const dial_num_states = 100;

    const inputs_file =  std.fs.cwd().openFile("../inputs/01.txt", .{ .mode = .read_only })
        catch {std.log.err("Could not open inputs for day one.", .{}); return; };
    defer inputs_file.close();

    var instruction_buffer: [16]u8 = undefined;
    var reader: std.fs.File.Reader = inputs_file.reader(&instruction_buffer);

    var password: i32 = 0;
    var dial: i32 = dial_start;
    while (true) {

        const instruction = reader.interface.takeDelimiterExclusive('\n') catch  |err| {
            if (err != error.EndOfStream) { std.log.err("Encountered error {}", .{err}); }
            break;
        };

        // get amount to turn the dial from instruction
        var amount = std.fmt.parseInt(i32, instruction[1..], 10)
            catch {std.log.err("Could not parse amount from instruction {s}.", .{instruction}); return; };
        if (partTwo) { password += @divFloor(amount, dial_num_states); }
        amount = @mod(amount, dial_num_states);

        // calculate new dial value
        const new_value = if (instruction[0] == 'L') dial - amount else dial + amount;

        if (partTwo) {
            if (new_value < 0 and dial != 0) { password += 1; }
            else if (new_value > dial_num_states) { password += 1; }
        }

        // update dial
        dial = @mod(new_value + @as(i32, dial_num_states), dial_num_states);

        // increment password if dial ends up at 0
        if (dial == 0) {
            password += 1;
        }
    }

    std.debug.print("\nPassword is {d}", .{password});
}

const SolutionFunction = *const fn(bool) void;
pub const SOLUTIONS: [1]SolutionFunction = .{
    secretEntrance,
};
