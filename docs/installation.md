# Installation and removal

Reference target: Delphi 13 Florence, Studio **37.0**, VCL, Release/Win32. Git and Windows PowerShell are required; MSBuild is loaded through the detected `rsvars.bat`. Python 3 runs validation. Boss is optional and was not found on the validation host.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/install.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1 -Target Demo -Run
python scripts/validate.py fast
python scripts/validate.py full
```

The installer detects Studio 37.0 from HKCU/HKLM, or accepts `-DelphiRoot`. It obtains Virtual TreeView **V8.5**, verifies the lockfile commit and refuses modified tracked dependency sources. `-VirtualTreeRoot C:\path\Virtual-TreeView` selects an existing checkout at that exact commit. Package projects are discovered under the dependency's Packages directory and selected for its modern RAD Studio target. Upstream projects determine their source dependencies; explicit output directories avoid assumptions about upstream build output.

It builds VirtualTreesR, VirtualTreesD, RhemaVCLR and RhemaVCLD in that order. BPLs, DCPs and DCUs remain under `build\Win32`; `build\environment.json` records resolved paths. Missing artifacts or compiler errors fail the command. No dependency sources or generated binaries are distributed. A shared installation is preserved; an existing unverified binary alone is not accepted as evidence of the pinned dependency.

## IDE registration

For a new alternate profile, first start Delphi with `bds.exe -rRhemaVCLValidation -pDelphi`, finish its initial setup and close it. This is how the validation profile was initialized. Close Delphi before any package rebuild, then register in that isolated profile:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/install.ps1 -InstallIde -IdeProfile RhemaVCLValidation
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/start-ide.ps1 -IdeProfile RhemaVCLValidation
```

This explicitly requests HKCU Known Packages registration under the named profile. `-IdeProfile` defaults to BDS; use the tested alternate profile to preserve existing installations. Repeating it for the same paths does not add duplicate values. It refuses an already registered VirtualTreesD at a different path and refuses the legacy RhemAliceFood design package, whose TRhem class names can conflict. **On the validation host these existing registrations block installation into the primary BDS profile.** The user authorized a separate profile, which passed IDE acceptance. The script does not disable or replace existing registrations. Do not remove a shared dependency used by other applications.

After registration, start Delphi, create a **new VCL Forms Application**, locate the Rhema VCL palette, drop controls, save and reopen the form, compile and run. Test runtime theme changes. These steps passed on the validation host in RhemaVCLValidation; see [the exact scope](validation.md).

For source compilation, add absolute paths to this checkout's `source` and the pinned Virtual TreeView `Source` to the application's Project Options > Delphi Compiler > Search path. For runtime packages also add `build\Win32\dcp`, enable the appropriate packages and deploy matching BPLs; the sample projects currently compile sources into their executables. The installer leaves global Library Path unchanged.

## Uninstall

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/uninstall.ps1 -IdeProfile RhemaVCLValidation -WhatIf
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/uninstall.ps1 -IdeProfile RhemaVCLValidation
```

Close Delphi first. The manifest limits removal to the RhemaVCLD registration owned by this checkout. Repeating removal without a manifest is a no-op. Virtual TreeView registrations, files and all source directories are preserved. Keep `build\installed-<profile>.json` until uninstall; do not move the checkout while installed. WhatIf, actual removal, repeated no-op and reinstallation were verified in the alternate profile. The local VirtualTreesD registration is deliberately retained.

## Boss and compatibility

`boss.json` declares source version 0.1.1. No installed Boss executable was available, so its schema and source acquisition commands are **unverified**; no Boss installation command is advertised as tested. Virtual TreeView is resolved by the lockfile installer, not by the empty Boss dependencies object. Source acquisition, package compilation and IDE design-time registration are distinct operations.

Delphi 13 Win32 compilation, executable tests and isolated-profile IDE acceptance were verified. Community Edition was not installed or tested; check the edition's package/toolchain capabilities and applicable Embarcadero terms before using it. No claim of CE compatibility is made.

## Alternate profile reference

`start-ide.ps1` gives only the child IDE process a PATH containing local BPLs. It does not alter the global environment or Library Path. The profile uses `HKCU\Software\Embarcadero\RhemaVCLValidation\37.0`; normal Delphi starts continue to use BDS. The official [Settings Migration Tool documentation](https://docwiki.embarcadero.com/RADStudio/Florence/en/Settings_Migration_Tool) describes `bds.exe -r <profile>` and the alternate registry root.

## Source archive

After committing source changes, `powershell -NoProfile -File scripts/package-source.ps1` creates `build\rhema-vcl-0.1.1-source.zip` from tracked Git contents only. It does not create a tag or publish a release. Obtain/review the external dependencies separately; their sources and proprietary Delphi files are excluded. The library is MIT licensed; external dependencies retain their own licenses.
