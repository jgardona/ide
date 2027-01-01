program brandimages;
{ Draws the project version on the Spartan pictures.

    brandimages [--root=<repo>] [--icons] [--check]

  Exit status: 0 done or up to date, 1 stale (--check), 2 something is missing. }

{$mode unleashed}

uses
  SysUtils, BrandSvg, BrandCheck, BrandGenerator, BrandRender;

type

  { TBrandCommand }

  TBrandCommand = class
  private
    FRoot: string;
    FIcons: Boolean;
    FCheck: Boolean;
    procedure ReadArguments;
  public
    function Run: Integer;
  end;

procedure TBrandCommand.ReadArguments;
begin
  FRoot := GetCurrentDir;
  for var i := 1 to ParamCount do
  begin
    var Argument := ParamStr(i);
    if Argument = '--icons' then FIcons := True
    else if Argument = '--check' then FCheck := True
    else if Argument.StartsWith('--root=') then FRoot := Argument.Substring(7)
    else raise EBrandError.Create('unknown option: ' + Argument);
  end;
  FRoot := ExpandFileName(FRoot);
end;

function TBrandCommand.Run: Integer;
begin
  ReadArguments;
  if FCheck then
  begin
    var Check := TBrandCheck.Create(FRoot);
    try
      var Problem := Check.Problem;
      if Problem = '' then exit(0);
      writeln(Problem);
      exit(1);
    finally
      Check.Free;
    end;
  end;
  var Generator := TBrandGenerator.Create(FRoot, TToolRenderer.Create);
  try
    Generator.BuildImages;
    if FIcons then Generator.BuildIcons;
  finally
    Generator.Free;
  end;
  Result := 0;
end;

begin
  var Command := TBrandCommand.Create;
  try
    try
      ExitCode := Command.Run;
    except
      on E: Exception do
      begin
        writeln(StdErr, 'brandimages: ', E.Message);
        ExitCode := 2;
      end;
    end;
  finally
    Command.Free;
  end;
end.
