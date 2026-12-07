const std = @import("std");

pub fn build(b: *std.Build) void {
    if (b.option(bool, "source-only", "Expose source files without resolving SDK dependencies") orelse false) return;
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const sdk = b.lazyDependency("zengy", .{ .target = target, .optimize = optimize, .@"sdk-only" = true }) orelse return;
    const module = b.addModule("ui_markup", .{ .root_source_file = b.path("src/ui_markup.zig"), .target = target, .optimize = optimize, .link_libc = false });
    module.addImport("ui_core", sdk.module("ui_core"));
    const test_mod = b.createModule(.{ .root_source_file = b.path("tests/ui_frontends_tests.zig"), .target = target, .optimize = optimize, .link_libc = false });
    test_mod.addImport("ui_markup", module);
    test_mod.addImport("ui_core", sdk.module("ui_core"));
    const unit_tests = b.addTest(.{ .root_module = test_mod });
    const test_step = b.step("test", "Run package tests");
    test_step.dependOn(&b.addRunArtifact(unit_tests).step);
}

/// Compose against the consuming project's single SDK instance.
pub fn createZengyModule(b: *std.Build, package: *std.Build.Dependency, sdk: *std.Build.Dependency, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, selected: *const std.StringHashMapUnmanaged(*std.Build.Module)) *std.Build.Module {
    _ = selected;
    const module = b.createModule(.{ .root_source_file = package.path("src/ui_markup.zig"), .target = target, .optimize = optimize, .link_libc = false });
    module.addImport("ui_core", sdk.module("ui_core"));
    return module;
}
