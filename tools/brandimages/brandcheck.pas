unit BrandCheck;
{ Reads the project version and tells whether the generated images carry it. }

{$mode unleashed}

interface

uses
  Classes, SysUtils, BrandSvg, BrandPng;

type

  { TBrandCheck }

  TBrandCheck = class
  private
    FRoot: string;
  public
    constructor Create(const ARoot: string);
    function Version: string;
    // empty, if the images match the version
    function Problem: string;
  end;

// stateless file helpers
function LoadBytes(const AFile: string): RawByteString;
procedure SaveBytes(const AFile: string; const AData: RawByteString);

implementation

function LoadBytes(const AFile: string): RawByteString;
begin
  if not FileExists(AFile) then
    raise EBrandError.Create('missing file: ' + AFile);
  var Stream := TFileStream.Create(AFile, fmOpenRead or fmShareDenyNone);
  try
    SetLength(Result, Stream.Size);
    if Result <> '' then Stream.ReadBuffer(Result[1], Length(Result));
  finally
    Stream.Free;
  end;
end;

procedure SaveBytes(const AFile: string; const AData: RawByteString);
begin
  var Stream := TFileStream.Create(AFile, fmCreate);
  try
    if AData <> '' then Stream.WriteBuffer(AData[1], Length(AData));
  finally
    Stream.Free;
  end;
end;

{ TBrandCheck }

constructor TBrandCheck.Create(const ARoot: string);
begin
  inherited Create;
  FRoot := IncludeTrailingPathDelimiter(ARoot);
end;

function TBrandCheck.Version: string;
begin
  var Text := Trim(LoadBytes(FRoot + 'ide/packages/ideconfig/unleashedversion.inc'));
  Result := Text.Trim(['''']);
  var Parts := Result.Split(['.']);
  var Valid := Length(Parts) = 3;
  for var Part in Parts do
    Valid := Valid and (IntToStr(StrToIntDef(Part, 0)) = Part);
  if not Valid then
    raise EBrandError.Create('unreadable version: ' + Text);
end;

function TBrandCheck.Problem: string;
begin
  var Expected := Version;
  var Resources := LoadBytes(FRoot + 'images/splash_logo.res');
  var Stamp := TPngStamp.Create;
  try
    for var Name in ['images/splash_logo.png', 'images/splash_about.png'] do
    begin
      var Data := LoadBytes(FRoot + Name);
      var Drawn := Stamp.ReadVersion(Data);
      if Drawn <> Expected then
        exit(Format('%s shows "%s", the version is %s', [Name, Drawn, Expected]));
      if Pos(Data, Resources) = 0 then
        exit('images/splash_logo.res does not contain ' + Name);
    end;
  finally
    Stamp.Free;
  end;
  Result := '';
end;

end.
