const std = @import("std");
const blst = @import("blst");

test "translated core and auxiliary APIs are linked" {
    try std.testing.expect(blst.blst_p1_generator() != null);
    try std.testing.expectEqual(@sizeOf(blst.blst_p1), blst.blst_p1_sizeof());
}
