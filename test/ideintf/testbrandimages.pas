unit TestBrandImages;

{$mode unleashed}

interface

uses
  Classes, SysUtils, fpcunit, testregistry,
  BrandSvg, BrandPng, BrandIcns, BrandCheck, BrandGenerator;

type

  { TFakeRenderer }

  TFakeRenderer = class(TInterfacedObject, IImageRenderer)
  private
    FFail: Boolean;
    FLog: TStrings; // "<art>:<size>" per rendered picture
  public
    constructor Create(AFail: Boolean; ALog: TStrings = nil);
    procedure RenderPng(const ASvgFile, APngFile: string; AWidth, AHeight: Integer);
    procedure MakeSplashResources(const AFolder: string);
    procedure MakeIcon(const APngFiles: array of string; const AIcoFile: string);
  end;

  { TTestBrandImages }

  TTestBrandImages = class(TTestCase)
  private
    FRoot: string;
    procedure MakeTree(const AVersion: string);
    procedure ComposeUnknownCharacter;
    procedure ComposeWithoutMarker;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure ComposerPlacesOneGlyphPerCharacter;
    procedure ComposerRejectsUnknownCharacter;
    procedure ComposerRejectsMissingMarker;
    procedure StampWritesAndReadsVersion;
    procedure IcnsHasMagicLengthAndEntries;
    procedure GeneratedImagesPassTheCheck;
    procedure StaleVersionFailsTheCheck;
    procedure FailedRenderChangesNothing;
    procedure SmallIconsUseTheSimpleArt;
    procedure MainWindowIconIsGenerated;
    procedure RepositoryImagesMatchTheVersion;
  end;

implementation

const
  Art = '<svg><defs>'
    + '<path id="glyph-v" data-advance="56"/><path id="glyph-1" data-advance="60"/>'
    + '<path id="glyph-2" data-advance="60"/><path id="glyph-3" data-advance="60"/>'
    + '<path id="glyph-dot" data-advance="28"/></defs><!--VERSION--></svg>';
  // signature and an empty IEND chunk
  Png = #137'PNG'#13#10#26#10#0#0#0#0'IEND'#$AE#$42#$60#$82;

procedure Save(const AFile: string; const AData: RawByteString);
begin
  ForceDirectories(ExtractFilePath(AFile));
  var Stream := TFileStream.Create(AFile, fmCreate);
  try
    if AData <> '' then Stream.WriteBuffer(AData[1], Length(AData));
  finally
    Stream.Free;
  end;
end;

{ TFakeRenderer }

constructor TFakeRenderer.Create(AFail: Boolean; ALog: TStrings);
begin
  inherited Create;
  FFail := AFail;
  FLog := ALog;
end;

procedure TFakeRenderer.RenderPng(const ASvgFile, APngFile: string; AWidth, AHeight: Integer);
begin
  if FLog <> nil then
    FLog.Add(ExtractFileName(ASvgFile) + ':' + IntToStr(AWidth));
  Save(APngFile, Png);
end;

procedure TFakeRenderer.MakeSplashResources(const AFolder: string);
begin
  if FFail then raise EBrandError.Create('missing tool');
  Save(AFolder + 'splash_logo.res', 'res'
    + LoadBytes(AFolder + 'splash_logo.png') + LoadBytes(AFolder + 'splash_about.png'));
  Save(AFolder + 'splash_logo.xpm', 'xpm');
end;

procedure TFakeRenderer.MakeIcon(const APngFiles: array of string; const AIcoFile: string);
begin
  Save(AIcoFile, 'ico');
end;

{ TTestBrandImages }

procedure TTestBrandImages.SetUp;
begin
  FRoot := IncludeTrailingPathDelimiter(GetTempFileName(GetTempDir, 'brand'));
end;

procedure DeleteTree(const AFolder: string);
begin
  var Found: TSearchRec;
  if FindFirst(AFolder + '*', faAnyFile, Found) = 0 then
  begin
    repeat
      if (Found.Name = '.') or (Found.Name = '..') then continue;
      if Found.Attr and faDirectory <> 0 then
        DeleteTree(AFolder + Found.Name + PathDelim)
      else
        DeleteFile(AFolder + Found.Name);
    until FindNext(Found) <> 0;
    FindClose(Found);
  end;
  RemoveDir(AFolder);
end;

procedure TTestBrandImages.TearDown;
begin
  DeleteTree(FRoot);
end;

procedure TTestBrandImages.MakeTree(const AVersion: string);
begin
  Save(FRoot + 'ide/packages/ideconfig/unleashedversion.inc', '''' + AVersion + '''' + #10);
  Save(FRoot + 'images/spartan/splash.svg', Art);
  Save(FRoot + 'images/spartan/about.svg', Art);
end;

procedure TTestBrandImages.ComposerPlacesOneGlyphPerCharacter;
begin
  var Composer := TBrandComposer.Create;
  try
    var Svg := Composer.Compose(Art, '1.2.3');
    AssertTrue('v', Pos('href="#glyph-v" x="0"', Svg) > 0);
    AssertTrue('1', Pos('href="#glyph-1" x="56"', Svg) > 0);
    AssertTrue('dot', Pos('href="#glyph-dot" x="116"', Svg) > 0);
    AssertTrue('3', Pos('href="#glyph-3" x="232"', Svg) > 0);
    AssertEquals('marker', 0, Pos('<!--VERSION-->', Svg));
  finally
    Composer.Free;
  end;
end;

procedure TTestBrandImages.ComposeUnknownCharacter;
begin
  var Composer := TBrandComposer.Create;
  try
    Composer.Compose(Art, '1.9.0');
  finally
    Composer.Free;
  end;
end;

procedure TTestBrandImages.ComposeWithoutMarker;
begin
  var Composer := TBrandComposer.Create;
  try
    Composer.Compose('<svg/>', '1.2.3');
  finally
    Composer.Free;
  end;
end;

procedure TTestBrandImages.ComposerRejectsUnknownCharacter;
begin
  AssertException(EBrandError, @ComposeUnknownCharacter);
end;

procedure TTestBrandImages.ComposerRejectsMissingMarker;
begin
  AssertException(EBrandError, @ComposeWithoutMarker);
end;

procedure TTestBrandImages.StampWritesAndReadsVersion;
begin
  var Stamp := TPngStamp.Create;
  try
    var Data := Stamp.Stamp(Png, '1.2.3');
    AssertEquals('1.2.3', Stamp.ReadVersion(Data));
    AssertEquals('stamping again replaces', Data, Stamp.Stamp(Data, '1.2.3'));
    AssertEquals('IEND stays last', Copy(Png, 9, 12), Copy(Data, Length(Data) - 11, 12));
    // a damaged chunk is not trusted
    var Broken := Data;
    Broken[Pos('1.2.3', Broken)] := '9';
    AssertEquals('', Stamp.ReadVersion(Broken));
  finally
    Stamp.Free;
  end;
end;

procedure TTestBrandImages.IcnsHasMagicLengthAndEntries;
begin
  var Writer := TIcnsWriter.Create;
  try
    Writer.Add(16, 'abc');
    Writer.Add(1024, 'de');
    var Data := Writer.Data;
    AssertEquals('icns'#0#0#0#29'icp4'#0#0#0#11'abc' + 'ic10'#0#0#0#10'de', Data);
  finally
    Writer.Free;
  end;
end;

procedure TTestBrandImages.GeneratedImagesPassTheCheck;
begin
  MakeTree('1.2.3');
  var Generator := TBrandGenerator.Create(FRoot, TFakeRenderer.Create(False));
  var Check := TBrandCheck.Create(FRoot);
  try
    Generator.BuildImages;
    AssertEquals('', Check.Problem);
  finally
    Check.Free;
    Generator.Free;
  end;
end;

procedure TTestBrandImages.StaleVersionFailsTheCheck;
begin
  MakeTree('1.2.3');
  var Generator := TBrandGenerator.Create(FRoot, TFakeRenderer.Create(False));
  var Check := TBrandCheck.Create(FRoot);
  try
    Generator.BuildImages;
    MakeTree('1.3.0');
    AssertTrue(Pos('1.3.0', Check.Problem) > 0);
  finally
    Check.Free;
    Generator.Free;
  end;
end;

procedure TTestBrandImages.FailedRenderChangesNothing;
begin
  MakeTree('1.2.3');
  var Generator := TBrandGenerator.Create(FRoot, TFakeRenderer.Create(True));
  try
    try
      Generator.BuildImages;
      Fail('no error');
    except
      on EBrandError do;
    end;
    AssertFalse(FileExists(FRoot + 'images/splash_logo.png'));
  finally
    Generator.Free;
  end;
end;

procedure TTestBrandImages.SmallIconsUseTheSimpleArt;
begin
  Save(FRoot + 'images/spartan/helmet.svg', '<svg/>');
  Save(FRoot + 'images/spartan/helmet-small.svg', '<svg/>');
  ForceDirectories(FRoot + 'images/icons');
  ForceDirectories(FRoot + 'images/windows');
  ForceDirectories(FRoot + 'ide');
  var Log := TStringList.Create;
  var Generator := TBrandGenerator.Create(FRoot, TFakeRenderer.Create(False, Log));
  try
    Generator.BuildIcons;
    for var Entry in ['helmet-small.svg:16', 'helmet-small.svg:24', 'helmet-small.svg:32',
      'helmet-small.svg:48', 'helmet.svg:64', 'helmet.svg:256', 'helmet.svg:1024'] do
      AssertTrue(Entry, Log.IndexOf(Entry) >= 0);
    AssertEquals('no detailed 16 px', -1, Log.IndexOf('helmet.svg:16'));
    AssertEquals('no detailed 32 px', -1, Log.IndexOf('helmet.svg:32'));
    AssertEquals('no detailed 48 px', -1, Log.IndexOf('helmet.svg:48'));
  finally
    Generator.Free;
    Log.Free;
  end;
end;

procedure TTestBrandImages.MainWindowIconIsGenerated;
begin
  MakeTree('1.1.0');
  Save(FRoot + 'images/spartan/helmet.svg', Art);
  Save(FRoot + 'images/spartan/helmet-small.svg', Art);
  for var Folder in ['images/icons', 'images/windows', 'ide'] do
    ForceDirectories(FRoot + Folder);
  var Generator := TBrandGenerator.Create(FRoot, TFakeRenderer.Create(False));
  try
    Generator.BuildIcons;
    // the IDE gives its main window this icon (WIN_MAIN in ide/mainbar.pas)
    AssertTrue(FileExists(FRoot + 'images/windows/win_main.ico'));
  finally
    Generator.Free;
  end;
end;

procedure TTestBrandImages.RepositoryImagesMatchTheVersion;
begin
  // the runner lives in test/
  var Check := TBrandCheck.Create(ExpandFileName(ExtractFilePath(ParamStr(0)) + '../'));
  try
    AssertEquals('', Check.Problem);
  finally
    Check.Free;
  end;
end;

initialization
  RegisterTest(TTestBrandImages);

end.
