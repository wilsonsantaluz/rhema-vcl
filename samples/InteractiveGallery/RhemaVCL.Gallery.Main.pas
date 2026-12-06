unit RhemaVCL.Gallery.Main;
interface
uses
  System.Classes, Vcl.Forms, Vcl.Controls, Vcl.StdCtrls, Vcl.ExtCtrls,
  RhemaVCL.Controls, RhemaVCL.Theme, RhemaVCL.DataGrid, RhemaVCL.ImagePicker,
  RhemaVCL.Gallery.Controller;
type
  TGalleryForm = class(TForm)
    Sidebar, Page, Preview: TRhemCard;
    OverviewButton, GridButton, ReloadButton, ExportButton, FilterButton,
      DialogButton, EmptyButton, LoadingButton, ErrorButton: TRhemButton;
    ThemeCombo, PaletteCombo: TComboBox;
    ServerCheck: TCheckBox;
    Search: TRhemSearchBox;
    StatusTabs: TRhemTabBar;
    Pager: TRhemPagination;
    Grid: TRhemDataGrid;
    Picker: TRhemImagePicker;
    Field: TRhemFormField;
    NameEdit: TEdit;
    Badge: TRhemStatusIndicator;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ThemeChanged(Sender: TObject);
    procedure ReloadClick(Sender: TObject);
    procedure ServerClick(Sender: TObject);
    procedure ExportClick(Sender: TObject);
    procedure FilterClick(Sender: TObject);
    procedure DialogClick(Sender: TObject);
    procedure StateClick(Sender: TObject);
    procedure NavigateClick(Sender: TObject);
  private
    FController: TGalleryController;
  public
    procedure SmokeTest;
  end;
implementation
{$R *.dfm}
uses System.SysUtils, System.IOUtils, Winapi.Windows, Vcl.Graphics,
  Vcl.Imaging.pngimage, RhemaVCL.Dialog;
procedure TGalleryForm.SmokeTest;
var Bitmap: TBitmap; Png: TPngImage; DC: HDC; Dialog: TRhemDialogForm;
  procedure Check(ACondition: Boolean; const AMessage: string);
  begin
    if not ACondition then raise Exception.Create(AMessage);
  end;
  procedure Capture(const AName: string);
  begin
    Application.ProcessMessages;
    Repaint;
    Bitmap.SetSize(ClientWidth, ClientHeight);
    UpdateWindow(Handle);
    Sleep(150);
    DC := GetDC(Handle);
    try BitBlt(Bitmap.Canvas.Handle, 0, 0, ClientWidth, ClientHeight, DC, 0, 0, SRCCOPY);
    finally ReleaseDC(Handle, DC); end;
    Png.Assign(Bitmap);
    Png.SaveToFile('docs\screenshots\' + AName + '.png');
  end;
begin
  Show;
  ShowWindow(Handle, SW_SHOWNORMAL);
  SetForegroundWindow(Handle);
  Application.ProcessMessages;
  Check(Grid.Model.TotalCount = 83, 'Initial dataset');
  Search.Text := 'Sample item 001'; Search.OnSearch(Search);
  Check(Grid.Model.TotalCount = 1, 'Client search');
  Search.Text := ''; Search.OnSearch(Search);
  ServerCheck.Checked := True;
  ServerClick(nil);
  Check(Grid.Model.TotalCount = 83, 'Server total');
  Check(Grid.Model.ViewCount = 10, 'Server page');
  Pager.PageIndex := 1;
  Check(Grid.Model.RowAt(0).GetValue<string>('id') = '11', 'Server second page');
  Pager.PageIndex := 0;
  Grid.Model.SortColumn := 2;
  Grid.Model.SortDescending := True;
  FController.Reload(nil);
  Check(Grid.Model.RowAt(0).GetValue<string>('id') = '83', 'Server sort');
  Grid.Model.SortColumn := -1;
  FController.Reload(nil);
  Search.Text := 'Sample item 002'; Search.OnSearch(Search);
  Check(Grid.Model.TotalCount = 1, 'Server search');
  Search.Text := ''; Search.OnSearch(Search);
  Check(Grid.SelectById('2'), 'Selection');
  Grid.ColumnFilter['name'] := '003'; FController.Reload(nil);
  Check(Grid.Model.TotalCount = 1, 'Server column filter');
  Grid.ClearFilters;
  Grid.ExportToCsv('build\demo-export.csv');
  Check(TFile.Exists('build\demo-export.csv'), 'CSV export');
  Grid.ClearRows;
  Check(Grid.Model.ViewCount = 0, 'Empty');
  Grid.ShowLoading;
  Check(Grid.State = gsLoading, 'Loading');
  Grid.ShowError('Simulated error');
  Check(Grid.State = gsError, 'Error');
  FController.Reload(nil);
  Check(Grid.State = gsReady, 'Recovery');
  Dialog := TRhemDialogForm.Create(nil);
  Dialog.Free;
  ForceDirectories('docs\screenshots');
  Bitmap := TBitmap.Create; Png := TPngImage.Create;
  try
    Capture('gallery-light');
    ThemeCombo.ItemIndex := 2; ThemeChanged(nil);
    Capture('gallery-dark');
  finally Png.Free; Bitmap.Free; end;
  TFile.WriteAllText('build/demo-smoke.txt', 'PASS: DFM load, client/server search, filters, paging, selection, states, theme switch.');
end;
procedure TGalleryForm.FormCreate(Sender: TObject);
begin
  ThemeCombo.ItemIndex := 1;
  PaletteCombo.ItemIndex := 0;
  FController := TGalleryController.Create(Grid);
  ThemeChanged(nil);
end;
procedure TGalleryForm.FormDestroy(Sender: TObject);
begin
  FController.Free;
end;
procedure TGalleryForm.ThemeChanged(Sender: TObject);
begin
  TRhemTheme.Configure(TRhemThemeMode(ThemeCombo.ItemIndex), TRhemPalette(PaletteCombo.ItemIndex));
  Color := TRhemTheme.Tokens.Background;
end;
procedure TGalleryForm.ReloadClick(Sender: TObject);
begin
  FController.Reload(Sender);
end;
procedure TGalleryForm.ServerClick(Sender: TObject);
begin
  FController.SetServerMode(ServerCheck.Checked);
end;
procedure TGalleryForm.ExportClick(Sender: TObject);
begin
  Grid.ExportWithDialog;
end;
procedure TGalleryForm.FilterClick(Sender: TObject);
begin
  Grid.ShowFilterPanel(FilterButton);
end;
procedure TGalleryForm.DialogClick(Sender: TObject);
begin
  TRhemDialog.Info('Rhema VCL', 'This dialog uses the active semantic tokens. All gallery data is fictional.');
end;
procedure TGalleryForm.StateClick(Sender: TObject);
begin
  if Sender = EmptyButton then Grid.ClearRows
  else if Sender = LoadingButton then Grid.ShowLoading('Loading simulated data...')
  else Grid.ShowError('Simulated service error. Click Reload to recover.');
end;
procedure TGalleryForm.NavigateClick(Sender: TObject);
begin
  Preview.Visible := Sender = OverviewButton;
  if Preview.Visible then NameEdit.SetFocus else Grid.SetFocus;
end;
end.
