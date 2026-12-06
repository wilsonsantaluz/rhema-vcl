# Rhema VCL Components

![Rhema VCL](assets/brand/banner.svg)

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

**Modern components. Native Delphi.**

Theme-aware Delphi 13 VCL component library, extracted from the UI infrastructure of a real desktop application. Includes designer-ready published controls, runtime/design-time packages, Virtual TreeView data grid, theme tokens, image picker, and component gallery.

> **0.1.2 source release:** Delphi 13 Win32 package compilation and automated validation are recorded in [validation](docs/validation.md). This patch wires the ComponentGallery toolbar to the real grid actions — filter panel, column chooser, CSV export and refresh — matching the behaviour already shown in the InteractiveGallery. IDE registration, palette placement, a fresh VCL application and uninstall were verified in an isolated IDE profile; the primary profile and other Delphi editions are outside that verification. No binary release is published.

[Português (Brasil)](README.pt-BR.md) · [Installation](docs/installation.md) · [Examples](docs/examples.md) · [Validation](docs/validation.md)

## Gallery

| Light mode | Dark mode |
| --- | --- |
| ![Light VCL gallery](docs/screenshots/gallery-light.png) | ![Dark VCL gallery](docs/screenshots/gallery-dark.png) |

Actual Windows VCL screenshots from the validation session. [IDE palette](docs/screenshots/designer-palette.png) · [Fresh VCL application](docs/screenshots/designer-smoke-runtime.png).

## Highlights

- Nine designer-registered controls, plus a DFM-backed dialog facade.
- Six reference palettes, light/dark/VCL style modes and custom semantic tokens.
- JSON grid with client/server query modes; no database or HTTP dependency.
- Delphi 13 Win32 validation record: 16 DUnitX tests passed; isolated-profile installation, reinstall and uninstall verified.

## Available components

| Component | Purpose |
| --- | --- |
| `TRhemCard` | Themeable cards and layout surfaces |
| `TRhemButton` | Iconic, primary/secondary/ghost/danger buttons |
| `TRhemDataGrid` | Virtual TreeView powered JSON grid, search, sorting, filters, pagination, CSV |
| `TRhemSearchBox` | Search and clear |
| `TRhemTabBar` | Tabs and segmented controls |
| `TRhemPagination` | Client/server page navigation |
| `TRhemFormField` | Label/editor/validation container |
| `TRhemStatusIndicator` | Semantic badges |
| `TRhemImagePicker` | Preview, validation and image preparation |
| `TRhemDialog` | Confirmations, message and input dialogs |
| `TRhemTheme`/`TRhemTokens` | Semantic tokens driven by VCL Styles |
| `TRhemIcons` | Embedded themed icon masks |

## Requirements

- Delphi 13 Florence, Win32, Windows desktop; other platforms/versions not verified.
- [Virtual TreeView v8.5](https://github.com/JAM-Software/Virtual-TreeView), external package and separate MPL/LGPL licensing.
- No database, Firebird, Horse or restaurant application code is needed.

## Quick start (build without IDE registration)

```powershell
git clone https://github.com/wilsonsantaluz/rhema-vcl.git
cd rhema-vcl
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/install.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1 -Target Demo -Run
```

## IDE installation

Initialize the alternate Delphi profile first using `bds.exe -rRhemaVCLValidation -pDelphi`, finish initial setup and close the IDE. Then run from the checkout:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/install.ps1 -InstallIde -IdeProfile RhemaVCLValidation
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/start-ide.ps1 -IdeProfile RhemaVCLValidation
```

The script detects Delphi 13, obtains pinned Virtual TreeView sources and builds locally. IDE registration is optional and refuses conflicting existing packages. Close the IDE before registration. The installer leaves global Library Path unchanged; add the library and Virtual TreeView source paths to your project as described in [installation and uninstall details](docs/installation.md).

## Delphi example

```pascal
uses RhemaVCL.Controls, RhemaVCL.Theme;

procedure TForm1.FormCreate(Sender: TObject);
var
  Card: TRhemCard;
  Save: TRhemButton;
begin
  Card := TRhemCard.Create(Self);
  Card.Parent := Self;
  Card.Align := alClient;
  Card.Variant := cvPage;
  Card.Padding.SetBounds(24, 16, 24, 16);
  Card.Title := 'Customers';

  Save := TRhemButton.Create(Self);
  Save.Parent := Card;
  Save.Align := alTop;
  Save.Kind := bkPrimary;
  Save.Caption := 'Save';
  Save.IconName := 'save';
end;
```

`TRhemDataGrid.SetRows` accepts `System.JSON.TJSONArray`; the grid does not make API/database connections itself.

## Themes

`TRhemTheme.Configure(tmDark, rpOceanBlue)` switches existing controls at runtime. Light, dark, active VCL Style, six reference palettes and complete custom tokens are supported. See [themes](docs/theming.md).

The original binary icon resource is included byte-for-byte; regeneration is optional. Native VCL editors follow their own active style; Rhema dark mode does not restyle the entire Windows desktop.

## Interactive gallery and validation

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/install.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1 -Target Demo -Run
python scripts/validate.py fast
# Close Delphi before full validation (package rebuild).
python scripts/validate.py full
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/uninstall.ps1 -IdeProfile RhemaVCLValidation
```

The demo is authored in PAS/DFM and demonstrates controls plus client/server grid behavior with fictional data. [Real light/dark screenshots](docs/screenshots) are captured from the running VCL window; capture is separate from fast validation. [Component examples](docs/examples.md), [architecture](docs/architecture.md), and [validation scope and limitations](docs/validation.md).

## Layout

- `source/` reusable Pascal VCL units and paired Dialog DFM
- `packages/` runtime (`RhemaVCLR`) and design-time (`RhemaVCLD`) packages
- `samples/ComponentGallery/` original capture utility
- `samples/InteractiveGallery/` designer-authored interactive demo and controller
- `tests/` DUnitX component tests
- `scripts/` build/install and icon generation
- `docs/` component, theme and installation guidance

## Boss

A source-package `boss.json` is included, but Boss integration **has not been verified** and Boss does not automatically register design-time BPLs. Use the PowerShell installer for IDE registration.

## Licensing

Distributed under the [MIT License](LICENSE), copyright (c) 2026 Wilson Luz - WS Informatica. Virtual TreeView retains its own license. Contributions are welcome.

See [provenance](docs/origin.md) and [contributing](CONTRIBUTING.md).
