program RhemaVCL.InteractiveGallery;
uses
  System.SysUtils, System.IOUtils, Vcl.Forms,
  RhemaVCL.Gallery.Main in 'RhemaVCL.Gallery.Main.pas' {GalleryForm},
  RhemaVCL.Gallery.Controller in 'RhemaVCL.Gallery.Controller.pas';
var GalleryForm: TGalleryForm;
begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  try
    Application.CreateForm(TGalleryForm, GalleryForm);
    if FindCmdLineSwitch('smoke') then
    begin
      GalleryForm.SmokeTest;
      GalleryForm.Free;
    end
    else Application.Run;
  except
    on E: Exception do
    begin
      System.ExitCode := 1;
      ForceDirectories('build');
      TFile.WriteAllText('build/demo-error.txt', E.ClassName + ': ' + E.Message);
      if not FindCmdLineSwitch('smoke') then raise;
    end;
  end;
end.
