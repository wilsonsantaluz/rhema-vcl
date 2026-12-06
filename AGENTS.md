# Development guidance

- This repository distributes VCL visual components, not business entities or restaurant code.
- Preserve Delphi Designer compatibility, runtime/design packages and serialized properties in DFMs.
- Delphi 13 Win32 reference target; tests and IDE installation require a Windows Delphi host.
- Virtual TreeView is an external dependency under its own license. Do not vendor it.
- Keep validation proportional. Never claim installation works without compiling packages and opening a fresh VCL project in the IDE.
- Do not publish binaries, claim Boss compatibility or apply a source license without successful verification and ownership review.
