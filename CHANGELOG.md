# Changelog

## 0.1.1 — project-file compatibility fix (2026-12-06)

- Rewrote all five owned `.dproj` files (`packages\RhemaVCLR.dproj`, `packages\RhemaVCLD.dproj`, both sample galleries and `tests\RhemaVCL.Tests.dproj`) to the IDE-native Delphi 13 shape with `<ProjectVersion>20.4</ProjectVersion>`, `BuildConfiguration` entries and the `ProjectExtensions`/`BorlandProject` block, preserving every GUID, name, search path, namespace, output folder, `DCC_UsePackage` and package setting.
- Fixes the access violation in `Xml.XMLIniFile.FindXmlNodeOrAdd` (`xmlrtl370.bpl`) raised when Delphi 13 saves a project declaring the older `20.3` version during Compile All.
- Verified headlessly on Delphi 13 Florence / Studio 37.0: both runtime and design packages, ComponentGallery, InteractiveGallery and the DUnitX project compile; targeted theme tests 2/2 pass.
- No source unit, DFM or public API changed in this release. Every component feature of 0.1.0 — including `TRhemDataGrid` search, status filter, per-column filters (`ColumnFilter`, `ClearFilters`, `ShowFilterPanel`), selection, CSV and row actions — is unchanged.

## 0.1.0 — source candidate (2026-12-05)

- Added Delphi package projects/group, executable DUnitX project and proportional validation profiles.
- Corrected explicit UTF-8 source detection; retained every baseline test (16 tests pass).
- Added light/dark/style modes, six semantic palettes, custom tokens and runtime notifications.
- Added a Designer-authored interactive gallery with fictional client/server data and real captures.
- Added original Tool Palette badges and preserved existing property editors and runtime icon masks.
- Reworked installation for isolated outputs and named IDE profiles; added bounded uninstall and source packaging scripts.
- Verified installation/reinstallation/uninstall and a new VCL application's Designer/build/run in an isolated Delphi 13 profile.
- Updated English/Portuguese guidance, examples and evidence. Boss and Community Edition remain unverified; neither is a release requirement. MIT licensing authorized by Wilson Luz - WS Informatica.
