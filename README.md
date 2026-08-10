[blst](https://github.com/supranational/blst/) packaged for [Zig](https://ziglang.org/)

# Usage

```sh
zig fetch --save git+https://github.com/ChainSafe/blst.zig.git
```

```zig
const blst_dep = b.dependency("blst", .{
    .target = target,
    .optimize = optimize,
});

your_exe.root_module.addImport("blst", blst_dep.module("blst"));
```

The module contains the translated declarations from `blst.h` and
`blst_aux.h`, and links the native library automatically:

```zig
const blst = @import("blst");

const generator = blst.blst_p1_generator();
```
