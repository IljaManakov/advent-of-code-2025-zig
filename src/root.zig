//! By convention, root.zig is the root source file when making a library.
const std = @import("std");


pub fn secretEntrance(partTwo: bool) void {
    const dial_start = 50;
    const dial_num_states = 100;

    const inputs_file =  std.fs.cwd().openFile("../inputs/01.txt", .{ .mode = .read_only })
        catch {std.log.err("Could not open inputs for day one.", .{}); return; };
    defer inputs_file.close();

    var instruction_buffer: [16]u8 = undefined;
    var reader = inputs_file.reader(&instruction_buffer);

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


pub fn giftShop(partTwo: bool) void {
 	const inputs_file =  std.fs.cwd().openFile("../inputs/02.txt", .{ .mode = .read_only })
        catch {std.log.err("Could not open inputs for day two.", .{}); return; };
    defer inputs_file.close();

    var id_range_buffer: [128]u8 = undefined;
    var reader = inputs_file.reader(&id_range_buffer);

    while(true) {
        var id_range: []const u8 = reader.interface.takeDelimiterExclusive(',') catch  |err| {
            if (err != error.EndOfStream) { std.log.err("Encountered error {}", .{err}); }
            break;
        };
        id_range = std.mem.trimEnd(u8, id_range, &std.ascii.whitespace);

        const dash_position = std.mem.indexOfScalar(u8, id_range, '-') orelse id_range.len - 1;
        const id_to_int = fn (id: []const u8) ?u64 {
            return std.fmt.parseInt(u64, id_range[0..dash_position], 10)
                catch |err| {
                    std.log.err("Got error {}", .{err});
                    return null;
                }
        };

        const start_id = id_to_int(id_range[0..dash_position]) orelse return;
        const end_id = id_to_int(id_range[dash_position+1..]) orelse return;

        for (start_id..end_id) |id|{
        }

        std.debug.print("Checking range {d} to {d}\n", .{start_id, end_id});
    }

    std.debug.print("part {}", .{partTwo});

}


const SolutionFunction = *const fn(bool) void;
pub const SOLUTIONS: [2]SolutionFunction = .{
    secretEntrance,
    giftShop
};
