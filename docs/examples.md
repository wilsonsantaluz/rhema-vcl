# Small component examples

Install/compile the packages as described in [installation](installation.md). In a new VCL Forms Application, add the source paths, drop controls from Rhema VCL onto the form and edit published properties in the Object Inspector. Save the form to retain its PAS/DFM pair. The interactive sample contains all palette controls serialized in its DFM and is the complete, compilable example.

The following event-handler fragments assume named components have been dropped on a form. Add the corresponding RhemaVCL units to uses.

| Component | Published properties / small example |
|---|---|
| TRhemCard | `Card.Title := 'Overview'; Card.TitleIcon := 'layers'; Card.Variant := cvPage;` |
| TRhemButton | `SaveButton.Caption := 'Save'; SaveButton.Kind := bkPrimary; SaveButton.IconName := 'save';` Assign OnClick in the Designer. Variants: bkPrimary, bkSecondary, bkGhost, bkDanger. |
| TRhemSearchBox | `Search.TextHint := 'Search items';` Assign `Grid.SearchBox := Search` to link its debounced OnSearch. |
| TRhemTabBar | `Tabs.Tabs.CommaText := 'All,Active,Inactive'; Tabs.Style := tsSegmented; Grid.StatusTabs := Tabs;` |
| TRhemPagination | `Pager.PageSize := 10; Grid.Pagination := Pager;` OnChange is linked by the grid. |
| TRhemStatusIndicator | `Badge.Caption := 'Ready'; Badge.Tone := rtSuccess;` Other tones: neutral, warning, danger, info, accent. |
| TRhemFormField | `Field.Caption := 'Name'; Field.Required := True; Field.ErrorText := 'Enter a value';` Nest a TEdit in the field using the Designer. |
| TRhemImagePicker | Set EmptyText/FormatsText and ReadOnly in the Object Inspector. Users select/drop a local image; no upload service is called. Image validation/preparation is provided by TRhemImageTools. |
| TRhemDataGrid | Configure Header.Columns: FieldName, Kind, SecondaryField, DecimalPlaces, TrueText/FalseText, Searchable, Filterable and Sortable. Set MultiSelect to enable checkboxes. |
| TRhemDialog | `TRhemDialog.Info('Example', 'Fictional data only');` or `if TRhemDialog.Confirm('Remove', 'Continue?') then ...;` It is a facade, not a palette control. |
| TRhemIcons | `TRhemIcons.Exists('save')` checks an icon; `TRhemIcons.Names` supplies available names. Buttons and cards tint masks from the active tokens. |

## Grid ownership and query flow

```pascal
var Rows: TJSONArray;
begin
  Rows := TJSONObject.ParseJSONValue(
    '[{"id":"1","name":"Sample item","active":true}]') as TJSONArray;
  try
    Grid.SetRows(Rows); // clones input; the caller retains ownership
  finally
    Rows.Free;
  end;
end;
```

Use `Grid.ColumnFilter['name'] := 'Sample'; Grid.Rebuild;` in client mode. ColumnFilter supports batching; setting it alone does not issue a query. In server mode, invoke your controller after setting filters; UI filter actions and search/sort/pagination emit OnQueryChanged. The controller reads SearchText, StatusFilter, SortField, SortDescending, PageIndex, PageSize and ColumnFilter; call `Grid.SetRows(PageRows, TotalMatchingRows)` when a response arrives. The demo performs these operations locally with a separate model.

`Grid.SelectById('1')` selects by KeyField. `Grid.ExportToCsv(FileName)` exports filtered client data; in server mode only loaded rows are available, so exporting all server pages belongs to the consumer. `ShowLoading`, `ShowError` and `ClearRows` demonstrate state changes; `SetRows` recovers to ready.

SearchBox.OnSearch, Pagination.OnChange and StatusTabs.OnChange are owned by the grid link; use OnQueryChanged to coordinate server behavior. Keep data access in a controller/service.
