# Validation record — 0.1.0 source candidate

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

## Installation scope and remaining release gates

The primary BDS profile already has RhemAliceFoodD and a shared VirtualTreesD. It was not unregistered or overwritten by the revised installer. Registration there is deliberately refused to prevent duplicate class/package conflicts. The authorized alternate profile uses local build artifacts; it remains installed and can be opened with `scripts/start-ide.ps1`. The IDE is closed after validation.

The baseline installer was exercised before revision and wrote its build outputs to the public BPL/DCP directories. The revised installer uses checkout-local output directories for every build; subsequent installation, uninstall and acceptance work used the alternate profile. Existing registrations and food-system sources were preserved.

No release/tag was published, no compiled executables or BPL/DCP build outputs were committed (runtime and design-time resources are tracked), and no source license was assigned. Ownership and runtime icon redistribution review still gate public distribution. Boss support and CE verification require their respective environments. Those limitations do not represent verified compatibility.
