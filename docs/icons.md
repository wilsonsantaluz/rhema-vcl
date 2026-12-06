# Icons and resources

`TRhemIcons` expects the compiled PNG-mask RCDATA resources in `source/RhemaVCL.Icons.res`. Icons come from the original `scripts/icons.py` vector drawings.

To regenerate on a Delphi Windows host: run `scripts/generate-icons.ps1`, which produces SVG source files, rasterizes PNG via Delphi Skia and generates the binary `.res`. The initial binary resource must be included and validated before a release; **this branch currently has no verified packaged resource**.
