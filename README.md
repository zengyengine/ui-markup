# UI markup

The optional UI frontend translates a small HTML-like markup vocabulary into UiTree. It is not a web browser or a full CSS parser. The SDK's UI core is independent of this provider. Use the external package's public API for custom Zig integration.

## Zig Build integration

For a consumer-owned SDK build, pass `.@"source-only" = true` in the package dependency options before composing the module with your selected SDK. This prevents a second SDK resolution; standalone package tests use the default build mode.

UI Markup is an optional frontend. Add it as a normal Zig dependency and compose its public module explicitly from your project's `build.zig`, passing the SDK dependency selected by the project. The game chooses when to parse markup and attach the resulting `UiTree`; the SDK does not discover or install frontends.

UI Markup 0.2.0 targets SDK 0.5.0. The package pins its SDK revision in `build.zig.zon`. Run `zig build test` with Zig 0.17.1. See the [provider documentation](https://github.com/zengyengine/website/blob/main/content/docs/packages/official/ui-markup.md) and [UI core contract](https://github.com/zengyengine/website/blob/main/content/docs/engine/ui.md).
