# Icons and resources

`TRhemIcons` expects the compiled PNG-mask RCDATA resources in `source/RhemaVCL.Icons.res`. Icons come from the original `scripts/icons.py` vector drawings.

To regenerate on a Delphi Windows host: run `scripts/generate-icons.ps1`, which produces SVG source files, rasterizes PNG via Delphi Skia and generates the binary `.res`. The original binary resource is included byte-for-byte (Git blob `b80a35934135b75de461270bb357c2b948e9d782`). Runtime icon handling was exercised in the recorded Delphi 13 validation; see [validation](validation.md). The separate design-time palette uses `resources/RhemaVCL.Palette.dcr`, with bitmap sources under `resources/palette/` and generation script `scripts/generate-palette-icons.ps1`. Runtime masks and design-time palette badges serve different purposes.
