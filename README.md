# Rhema VCL Components

**Modern components. Native Delphi.**

Theme-aware Delphi 13 VCL component library, extracted from the UI infrastructure of a real desktop application. Includes designer-ready published controls, runtime/design-time packages, Virtual TreeView data grid, theme tokens, image picker, and component gallery.

> **Pre-release / source preview:** The Delphi packages and installer have not yet been compiled or tested in this extracted repository. Do not treat this branch as a verified binary release.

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

## Installation (preview)

```powershell
git clone https://github.com/wilsonsantaluz/rhema-vcl.git
cd rhema-vcl
powershell -ExecutionPolicy Bypass -File scripts/install.ps1 -InstallIde
```

The script is provisional and requires an installed Delphi 13 toolchain; it obtains a pinned Virtual TreeView version and builds/registers packages. Close the IDE before running it. Read [installation details](docs/installation.md). Do not claim validated IDE installation until a clean Delphi run passes.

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

Use the Delphi `TStyleManager` to select an installed light/dark style. Controls calculate colors through `TRhemTheme.Tokens`. The initial reference palette is fixed; an end-user custom palette editor is not yet available.

The original binary icon resource is included byte-for-byte; regeneration is optional.

## Layout

- `source/` reusable Pascal VCL units and paired Dialog DFM
- `packages/` runtime (`RhemaVCLR`) and design-time (`RhemaVCLD`) packages
- `samples/ComponentGallery/` original gallery adapted for the new namespace
- `tests/` DUnitX component tests
- `scripts/` build/install and icon generation
- `docs/` component, theme and installation guidance

## Boss

A source-package `boss.json` is included, but Boss integration **has not been verified** and Boss does not automatically register design-time BPLs. Use the PowerShell installer for IDE registration.

## Licensing

Original source ownership and icon redistribution must be confirmed before publishing the library as an officially licensed release. Virtual TreeView is not vendored. The release intentionally has no license assertion until review.

See [provenance](docs/origin.md) and [contributing](CONTRIBUTING.md).
