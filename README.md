# UI markup

The optional UI frontend translates a small HTML-like markup vocabulary into UiTree. It is not a web browser or a full CSS parser. The SDK's UI core is independent of this provider. Use the external package's public API for custom Zig integration.

## Published release and installation

[v0.1.0](https://github.com/zengyengine/ui-markup/releases/tag/v0.1.0) is published for Zengy SDK v0.3.0; 0.2.0 targets SDK 0.4 (`engine = "^0.4.0"`) and is not yet published. From a compatible managed game:

```sh
zengy add ui-markup
```

Select the UI document using the supported manifest and frontend contract.

Managed projects generate provider composition; custom unmanaged applications wire their own dependencies. Consult the [registry](https://github.com/zengyengine/registry), [official documentation](https://github.com/zengyengine/website/blob/main/content/docs/packages/official/ui-markup.md) and [package usage](https://github.com/zengyengine/website/blob/main/content/docs/packages/using-packages.md). Run the standalone tests against the SDK pin in build.zig.zon. Published tags remain immutable.
