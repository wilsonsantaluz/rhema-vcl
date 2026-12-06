# Theming

Rhema controls use the active Delphi VCL Style. `TRhemTheme.Tokens` exposes semantic colors for dark and light styles. `TRhemTheme.ProductTokens(True/False)` exposes the built-in reference palette. Unknown styles derive token colors from StyleServices.

```pascal
uses Vcl.Themes, RhemaVCL.Theme;

if TStyleManager.TrySetStyle('Windows Modern Dark') then
  TRhemTheme.Invalidate;
```

The selected style must be installed and available. Theme switching is available; custom persisted palette definitions are not part of the current public API.
