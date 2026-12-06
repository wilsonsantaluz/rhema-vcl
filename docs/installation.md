# Installation preview

Requirements: Windows, Delphi 13 Florence Win32 (Studio registry version `37.0`), Git, PowerShell, MSBuild, Virtual TreeView V8.5 (pinned lockfile).

```powershell
powershell -ExecutionPolicy Bypass -File scripts/install.ps1
powershell -ExecutionPolicy Bypass -File scripts/install.ps1 -InstallIde
```

Without `-InstallIde`, the installer builds packages only. With it, it registers the design-time `RhemaVCLD370.bpl` in HKCU Known Packages; **close the Delphi IDE first**. The installer downloads and compiles the pinned Virtual TreeView runtime/design-time packages, then Rhema runtime/design-time packages. It will not run in this hosted Linux environment; the script remains **unvalidated**.

**Uninstall:** close the IDE, remove the `RhemaVCLD370.bpl` Known Packages registration and restart. Do not remove shared Virtual TreeView packages used by other projects.

**Boss:** source acquisition is separate from IDE package registration. The `boss.json` is a draft pending a Boss smoke test and should not be advertised as verified install support.
