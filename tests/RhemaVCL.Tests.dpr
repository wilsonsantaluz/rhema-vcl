program RhemaVCL.Tests;
{$APPTYPE CONSOLE}
uses
  System.SysUtils, Vcl.Forms,
  DUnitX.TestFramework, DUnitX.Loggers.Console, DUnitX.Loggers.XML.NUnit,
  RhemaVCL.Components.Tests in 'RhemaVCL.Components.Tests.pas';
var
  Runner: ITestRunner;
  Results: IRunResults;
begin
  try
    Application.Initialize;
    TDUnitX.CheckCommandLine;
    Runner := TDUnitX.CreateRunner;
    Runner.UseRTTI := True;
    Runner.AddLogger(TDUnitXConsoleLogger.Create(True));
    Runner.AddLogger(TDUnitXXMLNUnitFileLogger.Create('build\test-results.xml'));
    Results := Runner.Execute;
    if not Results.AllPassed then ExitCode := 1;
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 2;
    end;
  end;
end.
