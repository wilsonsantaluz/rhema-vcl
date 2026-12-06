# Architecture

`source/RhemaVCL.Theme.pas` owns semantic tokens, metrics, GDI+ painting and the immutable embedded runtime icon masks. Controls read these tokens and react to style notifications. Theme selection is process-wide and belongs on the VCL main thread.

`RhemaVCL.Controls` supplies designer controls, search, pagination and field containers. `RhemaVCL.ImagePicker` owns image preview/preparation. `RhemaVCL.Dialog` keeps its paired DFM. `RhemaVCL.DataGrid` adapts Virtual TreeView to JSON rows and delegates filtering, sorting and paging to TRhemGridModel; it has no data-service or database connection.

`RhemaVCLR` contains runtime units and requires the external VirtualTreesR package. `RhemaVCLD` requires designide and the runtime package; it registers nine palette controls, original Tool Palette badges and existing icon-name editors. `TRhemDialog` is a static facade over a DFM-backed form, not a palette component.

The original ComponentGallery remains a capture utility. InteractiveGallery is a separate DFM-based application; Gallery.Controller owns fictional JSON and simulates server-side processing with a separate grid model. Source-only sample builds do not require IDE registration. No food-system files are changed or required.

The build tree and dependency checkout are ignored by Git. Lockfiles, build scripts, source resources, tests and documentation form the 0.1.0 source distribution. Licensing remains a release gate; IDE acceptance was recorded for the isolated Delphi 13 profile (see [validation](validation.md)); there is no automatic tag, upload or binary publication.
