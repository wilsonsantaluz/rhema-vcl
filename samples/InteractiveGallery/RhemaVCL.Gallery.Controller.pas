unit RhemaVCL.Gallery.Controller;
interface
uses System.JSON, RhemaVCL.DataGrid;
type
  // Fake service/controller: owns data and processes server queries without I/O.
  TGalleryController = class
  private
    FGrid: TRhemDataGrid;
    FRows: TJSONArray;
    FBusy: Boolean;
  public
    constructor Create(AGrid: TRhemDataGrid);
    destructor Destroy; override;
    procedure Reload(Sender: TObject);
    procedure SetServerMode(AEnabled: Boolean);
  end;
implementation
uses System.SysUtils;
constructor TGalleryController.Create(AGrid: TRhemDataGrid);
var I: Integer;
begin
  inherited Create;
  FGrid := AGrid;
  FRows := TJSONArray.Create;
  for I := 1 to 83 do
    FRows.AddElement(TJSONObject.Create.AddPair('id', IntToStr(I))
      .AddPair('name', Format('Sample item %.3d', [I]))
      .AddPair('code', Format('DEMO-%.3d', [I]))
      .AddPair('quantity', TJSONNumber.Create(I * 3))
      .AddPair('amount', TJSONNumber.Create(I * 1250))
      .AddPair('updated', '2026-12-01T12:00:00Z')
      .AddPair('active', TJSONBool.Create(I mod 3 <> 0)));
  FGrid.OnQueryChanged := Reload;
  Reload(nil);
end;
destructor TGalleryController.Destroy;
begin
  FGrid.OnQueryChanged := nil;
  FRows.Free;
  inherited;
end;
procedure TGalleryController.SetServerMode(AEnabled: Boolean);
begin
  if AEnabled then FGrid.DataMode := dmServer else FGrid.DataMode := dmClient;
  Reload(nil);
end;
procedure TGalleryController.Reload(Sender: TObject);
var Model: TRhemGridModel; Page: TJSONArray; I: Integer; Def: TRhemColumnDef;
begin
  if FBusy then Exit;
  FBusy := True;
  try
    if FGrid.DataMode = dmClient then FGrid.SetRows(FRows)
    else
    begin
      Model := TRhemGridModel.Create;
      Page := TJSONArray.Create;
      try
        Model.SetColumns(FGrid.Model.Columns);
        Model.Search := FGrid.SearchText;
        Model.Status := FGrid.StatusFilter;
        Model.StatusField := FGrid.StatusField;
        Model.SortColumn := FGrid.Model.SortColumn;
        Model.SortDescending := FGrid.SortDescending;
        Model.PageIndex := FGrid.PageIndex;
        Model.PageSize := FGrid.PageSize;
        for Def in FGrid.Model.Columns do
          Model.Filter[Def.FieldName] := FGrid.ColumnFilter[Def.FieldName];
        Model.Load(FRows);
        Model.Apply;
        for I := 0 to Model.ViewCount - 1 do
          Page.AddElement(Model.RowAt(I).Clone as TJSONObject);
        FGrid.SetRows(Page, Model.TotalCount);
      finally Page.Free; Model.Free; end;
    end;
  finally FBusy := False; end;
end;
end.
