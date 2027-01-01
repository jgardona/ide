unit BrandIcns;
{ Writes a macOS icon container holding PNG images. }

{$mode unleashed}

interface

uses
  BrandSvg;

type

  { TIcnsWriter }

  TIcnsWriter = class
  private
    FEntries: RawByteString;
    function Long(AValue: Cardinal): RawByteString;
    function TypeOf(ASize: Integer): string;
  public
    procedure Add(ASize: Integer; const APng: RawByteString);
    function Data: RawByteString;
  end;

implementation

{ TIcnsWriter }

function TIcnsWriter.Long(AValue: Cardinal): RawByteString;
begin
  SetLength(Result, 4);
  for var i := 0 to 3 do
    Result[4 - i] := AnsiChar((AValue shr (8 * i)) and $FF);
end;

function TIcnsWriter.TypeOf(ASize: Integer): string;
begin
  case ASize of
    16: Result := 'icp4';
    32: Result := 'icp5';
    64: Result := 'icp6';
    128: Result := 'ic07';
    256: Result := 'ic08';
    512: Result := 'ic09';
    1024: Result := 'ic10';
  else
    raise EBrandError.CreateFmt('no icns type for size %d', [ASize]);
  end;
end;

procedure TIcnsWriter.Add(ASize: Integer; const APng: RawByteString);
begin
  FEntries += TypeOf(ASize) + Long(Length(APng) + 8) + APng;
end;

function TIcnsWriter.Data: RawByteString;
begin
  Result := 'icns' + Long(Length(FEntries) + 8) + FEntries;
end;

end.
