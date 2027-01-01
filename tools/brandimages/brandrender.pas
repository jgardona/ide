unit BrandRender;
{ Renders with the external tools rsvg-convert, ImageMagick and lazres. }

{$mode unleashed}

interface

uses
  Classes, SysUtils, process, BrandSvg, BrandGenerator;

type

  { TToolRenderer }

  TToolRenderer = class(TInterfacedObject, IImageRenderer)
  private
    procedure Run(const ATool, AFolder: string; const AArguments: array of string);
  public
    procedure RenderPng(const ASvgFile, APngFile: string; AWidth, AHeight: Integer);
    procedure MakeSplashResources(const AFolder: string);
    procedure MakeIcon(const APngFiles: array of string; const AIcoFile: string);
  end;

implementation

{ TToolRenderer }

procedure TToolRenderer.Run(const ATool, AFolder: string; const AArguments: array of string);
begin
  var Executable := ExeSearch(ATool{$IFDEF WINDOWS} + '.exe'{$ENDIF},
    GetEnvironmentVariable('PATH'));
  if Executable = '' then
    raise EBrandError.Create('missing tool: ' + ATool);
  var Tool := TProcess.Create(nil);
  try
    Tool.Executable := Executable;
    for var Argument in AArguments do
      Tool.Parameters.Add(Argument);
    if AFolder <> '' then
      Tool.CurrentDirectory := AFolder;
    Tool.Options := [poWaitOnExit];
    Tool.Execute;
    if Tool.ExitCode <> 0 then
      raise EBrandError.CreateFmt('%s failed with exit code %d', [ATool, Tool.ExitCode]);
  finally
    Tool.Free;
  end;
end;

procedure TToolRenderer.RenderPng(const ASvgFile, APngFile: string; AWidth, AHeight: Integer);
begin
  Run('rsvg-convert', '', ['-w', IntToStr(AWidth), '-h', IntToStr(AHeight),
    '-o', APngFile, ASvgFile]);
end;

procedure TToolRenderer.MakeSplashResources(const AFolder: string);
begin
  Run('lazres', AFolder, ['splash_logo.res', 'splash_logo.png', 'splash_about.png']);
  Run('magick', AFolder, ['splash_logo.png', '-colors', '256', 'splash_logo.xpm']);
end;

procedure TToolRenderer.MakeIcon(const APngFiles: array of string; const AIcoFile: string);
begin
  var Arguments: array of string;
  SetLength(Arguments, Length(APngFiles) + 1);
  for var i := 0 to High(APngFiles) do
    Arguments[i] := APngFiles[i];
  Arguments[High(Arguments)] := AIcoFile;
  Run('magick', '', Arguments);
end;

end.
