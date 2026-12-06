# Component overview

`RhemaVCL.Controls`: `TRhemCard`, `TRhemButton`, `TRhemTabBar`, `TRhemStatusIndicator`, `TRhemSearchBox`, `TRhemPagination`, `TRhemFormField`.

`RhemaVCL.DataGrid`: `TRhemDataGrid`, `TRhemGridModel` (pure model). Receives `TJSONArray`, provides sorting, filtering, pagination and selection. `dmClient` processes locally; `dmServer` emits `OnQueryChanged` for API-side queries. Requires Virtual TreeView 8.5.

`RhemaVCL.ImagePicker`: `TRhemImagePicker` with drag/drop preview and image-size/format checks; does not upload data.

`RhemaVCL.Dialog`: `TRhemDialog.Info`, `.Success`, `.Warning`, `.Error`, `.Confirm`, `.AskText`, `.AskFields`. Keep `RhemaVCL.Dialog.dfm` next to the Pascal unit.

`RhemaVCL.Theme`: `TRhemTokens`, `TRhemTheme.Tokens`, `TRhemMetrics` and `TRhemIcons`.

## DataGrid data

```pascal
var Rows: TJSONArray;
begin
  Rows := TJSONObject.ParseJSONValue('[{"id":"1","name":"Acme","active":true}]') as TJSONArray;
  try
    Grid.SetRows(Rows);
  finally
    Rows.Free;
  end;
end;
```

Configure `Header.Columns` and each `TRhemGridColumn.FieldName` in the IDE. Use controller/application services to obtain data; do not put business logic or database connections in visual controls.
