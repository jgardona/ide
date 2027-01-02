unit BrandGenerator;
{ Builds the images and icons from the source art. Everything is made in a
  temporary folder and copied only when all of it succeeded. }

{$mode unleashed}

interface

uses
  Classes, SysUtils, BrandSvg, BrandPng, BrandIcns, BrandCheck;

type

  IImageRenderer = interface
    ['{6E1B2A4C-9F0D-4C7E-8B0A-2D6F5C3E1A90}']
    procedure RenderPng(const ASvgFile, APngFile: string; AWidth, AHeight: Integer);
    // splash_logo.res and .xpm from the two PNG files in AFolder
    procedure MakeSplashResources(const AFolder: string);
    procedure MakeIcon(const APngFiles: array of string; const AIcoFile: string);
  end;

  { TBrandGenerator }

  TBrandGenerator = class
  private
    FRoot: string;
    FWork: string;
    FRenderer: IImageRenderer;
    FOutputs: TStringList; // file in FWork = target below FRoot
    procedure Start;
    procedure Finish;
    procedure Publish;
    procedure Output(const AWorkName, ATarget: string);
    function IconArt(ASize: Integer): string;
  public
    constructor Create(const ARoot: string; const ARenderer: IImageRenderer);
    destructor Destroy; override;
    procedure BuildImages;
    procedure BuildIcons;
  end;

implementation

{ TBrandGenerator }

constructor TBrandGenerator.Create(const ARoot: string; const ARenderer: IImageRenderer);
begin
  inherited Create;
  FRoot := IncludeTrailingPathDelimiter(ARoot);
  FRenderer := ARenderer;
  FOutputs := TStringList.Create;
end;

destructor TBrandGenerator.Destroy;
begin
  FOutputs.Free;
  inherited Destroy;
end;

procedure TBrandGenerator.Start;
begin
  FOutputs.Clear;
  FWork := IncludeTrailingPathDelimiter(GetTempFileName(GetTempDir, 'spartan'));
  if not ForceDirectories(FWork) then
    raise EBrandError.Create('cannot create ' + FWork);
end;

procedure TBrandGenerator.Output(const AWorkName, ATarget: string);
begin
  FOutputs.Add(AWorkName + '=' + ATarget);
end;

procedure TBrandGenerator.Publish;
begin
  // read all first, so a missing result leaves the tree as it was
  var Data: array of RawByteString;
  SetLength(Data, FOutputs.Count);
  for var i := 0 to FOutputs.Count - 1 do
    Data[i] := LoadBytes(FWork + FOutputs.Names[i]);
  for var i := 0 to FOutputs.Count - 1 do
    SaveBytes(FRoot + FOutputs.ValueFromIndex[i], Data[i]);
end;

procedure TBrandGenerator.Finish;
begin
  var Found: TSearchRec;
  if FindFirst(FWork + '*', faAnyFile, Found) = 0 then
  begin
    repeat
      if Found.Attr and faDirectory = 0 then
        DeleteFile(FWork + Found.Name);
    until FindNext(Found) <> 0;
    FindClose(Found);
  end;
  RemoveDir(FWork);
end;

procedure TBrandGenerator.BuildImages;
begin
  var Composer := TBrandComposer.Create;
  var Stamp := TPngStamp.Create;
  var Check := TBrandCheck.Create(FRoot);
  Start;
  try
    var Version := Check.Version;
    for var Name in ['splash=splash_logo', 'about=splash_about'] do
    begin
      var Parts := string(Name).Split(['=']);
      var Art := LoadBytes(FRoot + 'images/spartan/' + Parts[0] + '.svg');
      SaveBytes(FWork + Parts[0] + '.svg', Composer.Compose(Art, Version));
      var Png := FWork + Parts[1] + '.png';
      FRenderer.RenderPng(FWork + Parts[0] + '.svg', Png, 900, 600);
      SaveBytes(Png, Stamp.Stamp(LoadBytes(Png), Version));
      Output(Parts[1] + '.png', 'images/' + Parts[1] + '.png');
    end;
    FRenderer.MakeSplashResources(FWork);
    Output('splash_logo.res', 'images/splash_logo.res');
    Output('splash_logo.xpm', 'images/splash_logo.xpm');
    Publish;
  finally
    Finish;
    Check.Free;
    Stamp.Free;
    Composer.Free;
  end;
end;

function TBrandGenerator.IconArt(ASize: Integer): string;
begin
  // the ornaments of the detailed helmet turn into a blur in small icons
  if ASize <= 48 then
    Result := FRoot + 'images/spartan/helmet-small.svg'
  else
    Result := FRoot + 'images/spartan/helmet.svg';
end;

procedure TBrandGenerator.BuildIcons;
const
  IconSizes: array[0..6] of Integer = (16, 24, 32, 48, 64, 128, 256);
  IcnsSizes: array[0..6] of Integer = (16, 32, 64, 128, 256, 512, 1024);
begin
  var Icns := TIcnsWriter.Create;
  Start;
  try
    var Files: array of string;
    SetLength(Files, Length(IconSizes));
    for var i := 0 to High(IconSizes) do
    begin
      var Size := IconSizes[i];
      var Name := Format('lazarus%dx%d.png', [Size, Size]);
      Files[i] := FWork + Name;
      FRenderer.RenderPng(IconArt(Size), Files[i], Size, Size);
      Output(Name, 'images/icons/' + Name);
      if Size = 48 then
        Output(Name, 'images/ide_icon48x48.png');
    end;
    FRenderer.MakeIcon(Files, FWork + 'spartan.ico');
    for var Target in ['ide/lazarus.ico', 'ide/startlazarus.ico', 'images/mainicon.ico',
      'images/icons/lazarus.ico', 'images/windows/win_main.ico'] do
      Output('spartan.ico', Target);
    for var Size in IcnsSizes do
    begin
      var Png := FWork + Format('icns%d.png', [Size]);
      FRenderer.RenderPng(IconArt(Size), Png, Size, Size);
      Icns.Add(Size, LoadBytes(Png));
    end;
    SaveBytes(FWork + 'spartan.icns', Icns.Data);
    Output('spartan.icns', 'images/icons/lazarus.icns');
    SaveBytes(FWork + 'helmet.svg', LoadBytes(IconArt(256)));
    Output('helmet.svg', 'images/icons/lazarus.svg');
    Publish;
  finally
    Finish;
    Icns.Free;
  end;
end;

end.
