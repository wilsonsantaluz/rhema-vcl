# Validation record — 0.1.2 source release

Validation date: **2026-12-05**, Windows, Delphi 13 Florence / Studio 37.0, VCL, Win32. No claim is made for other compiler versions, Win64 or Community Edition.

| Check | Actual result |
|---|---|
| Virtual TreeView V8.5 | Locked commit eb27351b454ce330007d6c80f13250aa7e939918 obtained and built; external checkout only |
| Runtime RhemaVCLR370.bpl / RhemaVCLR.dcp | Compiled successfully |
| Design-time RhemaVCLD370.bpl / RhemaVCLD.dcp | Compiled successfully |
| RhemaVCL.groupproj | Built successfully with IDE closed |
| Original ComponentGallery | Compiled successfully; preserved |
| InteractiveGallery | Compiled and executed successfully, including DFM loading |
| DUnitX complete regression | **16 passed, 0 failed, 0 errored, 0 ignored** |
| Targeted theme checks | 2 passed, 0 failed |
| Runtime smoke | Client/server search, server page 2 and sort, filters, selection, CSV, empty/loading/error/recovery, dialog DFM loading and theme switching passed |
| IDE installation | Verified in the user-authorized alternate profile **RhemaVCLValidation**, not the primary BDS profile |
| Tool Palette / Designer | Rhema VCL category visible; TRhemButton selected from palette and placed in a new VCL application |
| Fresh VCL application | Created through File > New > Windows VCL Application; saved as build/DesignerSmoke; reopened with its TRhemButton DFM; compiled and executed from the IDE |
| Idempotence | Installer run twice for the alternate profile; one Known Packages value per design package |
| Uninstall | WhatIf, actual removal and repeated no-op exercised; only Rhema registration removed, VirtualTreesD and files preserved; reinstallation succeeded |
| Boss | Executable not found; schema/source acquisition not verified |
| Community Edition | Not installed/tested; compatibility not claimed |

The first full regression found two accent/search failures. Pascal files lacked a UTF-8 BOM, so the compiler read accented literals using the host code page. Explicit UTF-8 markers corrected the cause. All 13 original tests remain, with 3 additional tests for theme/custom tokens, palettes and component streaming. Full regression was repeated after that failure and passed. Subsequent palette bitmap transparency and demo layout changes received targeted build/IDE/runtime checks; no repeated full visual suite was used.

Compiler hints remain: unused private SelectColumn and one unused gallery local assignment. No compilation errors remain. BPL rebuilds require the IDE to be closed; a group-build attempt with packages loaded failed due to locked outputs and passed after closing the IDE. The installer now reports that condition before starting a build.

## Evidence

- [Light gallery](screenshots/gallery-light.png)
- [Dark gallery](screenshots/gallery-dark.png)
- [IDE Designer and Rhema palette](screenshots/designer-palette.png)
- [Fresh VCL application running](screenshots/designer-smoke-runtime.png)

These are real Windows/VCL captures, not generated mockups. Native combo/check controls still use the active Windows/VCL style; tmDark controls Rhema tokens, not the entire Windows desktop. The grid CSV in server mode contains loaded rows only. Simulated server work is synchronous and makes no network requests. ImagePicker file interaction, every property editor action and every DPI/style combination have not been exhaustively exercised.

Local machine-readable results: `build/test-results.xml`, `build/demo-smoke.txt`, `build/environment.json`. Local binaries and dependency sources are ignored, not published. Original runtime Icons.res SHA256 remains `e20fe123860707dcf92789fa4e79ecde497abfe1111755dce024695f918528c8`.

## Project-file correction (2026-12-06)

The five owned `.dproj` files (`packages\RhemaVCLD.dproj`, `packages\RhemaVCLR.dproj`, both sample galleries and `tests\RhemaVCL.Tests.dproj`) declared `<ProjectVersion>20.3</ProjectVersion>` and used a minimal hand-written MSBuild shape without the native `ProjectExtensions`/`BorlandProject` block or `BuildConfiguration` entries. The installed Delphi 13 Florence (Studio 37.0) writes 20.4 and expects that native shape; saving such a project while the IDE prepares a build raises an access violation in `Xml.XMLIniFile.FindXmlNodeOrAdd` (`xmlrtl370.bpl`).

All five were rewritten in the IDE-native form, preserving every setting (GUIDs, AppType, `GenDll`/`GenPackage`/`DllSuffix`, `DesignOnlyPackage` for the design package, namespaces, search paths, DCU/BPL/DCP/EXE outputs, `DCC_UsePackage`, debug/release defines) and declaring 20.4. Third-party projects under `build\deps\Virtual-TreeView` were not touched.

Verified on this host with headless commands only:

| Check | Actual result |
|---|---|
| XML parse of all five files; `ProjectVersion` = 20.4; `Borland.ProjectType` present | Passed; every `DCCReference` path resolves on disk |
| `python scripts/validate.py fast` (static checks + Theme tests) | PASS; tests compiled with compiler 37.0 and ran: 2 passed, 0 failed |
| `scripts\build.ps1 -Target Gallery` | Compiled successfully (compiler 37.0; only pre-existing hints) |
| `scripts\build.ps1 -Target Demo` | Compiled successfully (compiler 37.0; only pre-existing hints) |
| `msbuild packages\RhemaVCLR.dproj /t:Build /p:Config=Release /p:Platform=Win32` | Compiled successfully; `RhemaVCLR370.bpl` and `RhemaVCLR.dcp` regenerated |
| `msbuild packages\RhemaVCLD.dproj ...` | Compiled successfully; `RhemaVCLD370.bpl` and `RhemaVCLD.dcp` regenerated |

No IDE interaction was performed and no package was registered by this correction; the Compile All path in the IDE and Designer behaviour still require the owner's manual confirmation.

Release: `v0.1.1` is a source patch over `v0.1.0`. Only the five project files and documentation changed; no unit, DFM or public API changed, so the 0.1.0 automated and runtime evidence (16 regression tests, targeted theme tests, galleries, IDE installation in the alternate profile) still applies to the source tree.

## ComponentGallery toolbar wiring (2026-12-06)

`v0.1.2` is a sample-only patch over `v0.1.1`. `samples\ComponentGallery` previously created the four toolbar icon buttons (`download`, `columns`, `filter`, `refresh`) without any `OnClick` handler, so the gallery could not show the grid's filter panel, column chooser or export even though the components support them.

The buttons now call the real published operations through a small `TGalleryActions` helper: `ShowFilterPanel` (per-column filter popup), `ShowColumnChooser`, `ExportWithDialog` (CSV) and `SetRows` with the sample JSON again for refresh. No source unit, package, DFM or public API changed.

| Check | Actual result |
|---|---|
| `scripts\build.ps1 -Target Gallery` (headless, Delphi 13 / compiler 37.0) | Compiled successfully; only the pre-existing `SelectColumn` and unused-local hints |
| Behaviour verification | Not performed automatically: opening the gallery is GUI interaction, so the visual/manual review remains with the owner |

Release: `v0.1.2` requires no change to consumers; it demonstrates behaviour of the unchanged 0.1.0/0.1.1 components.

## Installation scope and remaining release gates

The primary BDS profile already has RhemAliceFoodD and a shared VirtualTreesD. It was not unregistered or overwritten by the revised installer. Registration there is deliberately refused to prevent duplicate class/package conflicts. The authorized alternate profile uses local build artifacts; it remains installed and can be opened with `scripts/start-ide.ps1`. The IDE is closed after validation.

The baseline installer was exercised before revision and wrote its build outputs to the public BPL/DCP directories. The revised installer uses checkout-local output directories for every build; subsequent installation, uninstall and acceptance work used the alternate profile. Existing registrations and food-system sources were preserved.

At validation time no tag or release was published. Compiled executables and BPL/DCP outputs were not committed; resources are tracked. MIT licensing was subsequently authorized. Boss and CE remain unverified and are not release requirements.
