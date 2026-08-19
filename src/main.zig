const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();

    // Accessing command line arguments:
    const args = try init.minimal.args.toSlice(arena);

    for (args) |arg| {
        std.log.info("Argument: {s}\n", .{arg});
    }
}
