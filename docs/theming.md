# Themes and palettes

Existing DFM properties and the `TRhemTheme`, `TRhemTokens`, `TRhemMetrics`, `TRhemIcons` API remain available. New APIs operate on the **VCL main thread**.

```pascal
TRhemTheme.Configure(tmLight, rpRhemaTeal);
TRhemTheme.Configure(tmDark, rpOceanBlue);
TRhemTheme.Configure(tmVclStyle, rpRhemaTeal);
```

Modes are light, dark and active VCL Style. In style mode, colors follow the active VCL style (the palette argument is retained but does not override that style). Native editors still follow VCL/native styling; selecting tmDark does not install a Windows dark theme or a VCL Style.

Reference palettes: `rpRhemaTeal`, `rpSageGreen`, `rpOceanBlue`, `rpGraphite`, `rpBurgundy`, `rpNeutral`. Each derives accent hover/pressed, selection, focus and soft colors from a central palette. `ProductTokens` preserves the original reference values.

```pascal
var Tokens: TRhemTokens;
begin
  Tokens := TRhemTheme.PaletteTokens(rpBurgundy, True);
  Tokens.Accent := MyBrandColor;
  Tokens.FocusRing := Tokens.Accent;
  TRhemTheme.ApplyCustom(Tokens);
end;
```

Custom tokens replace the complete record; derive them from `PaletteTokens` and keep related semantic fields consistent. `Configure` clears the custom override. `Invalidate` clears the cache while retaining mode/custom tokens; Configure/ApplyCustom additionally notify existing forms and descendants with CM_STYLECHANGED, so controls recalculate cached layout/colors and repaint. Future controls read the current tokens. Icons are cached as white masks and tinted at draw time; changing tokens needs no icon resource regeneration.

Semantic fields include Background, Surface, SurfaceElevated, Border, Text, TextMuted, Accent/Hover/Pressed, Success, Warning, Danger, Info, Selection and FocusRing. No persistence dependency is imposed. The consumer may store mode and palette names in an INI, JSON or its own settings service, validate restored values and call Configure during startup. A full custom palette must be serialized by that application if persistence is wanted.
