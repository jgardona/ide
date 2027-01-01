unit BrandPng;
{ Records in a PNG which version is drawn on it. }

{$mode unleashed}

interface

uses
  SysUtils, crc, BrandSvg;

type

  { TPngStamp }

  TPngStamp = class
  private
    function ReadLong(const AData: RawByteString; APos: Integer): Cardinal;
    function Long(AValue: Cardinal): RawByteString;
    function Crc(const AData: RawByteString): Cardinal;
    // position of the stamp chunk, or 0
    function Find(const APng: RawByteString): Integer;
  public
    function Stamp(const APng: RawByteString; const AVersion: string): RawByteString;
    // empty, if there is no intact stamp
    function ReadVersion(const APng: RawByteString): string;
  end;

implementation

const
  Signature = #137'PNG'#13#10#26#10;
  Keyword = 'SpartanVersion'#0;
  // length, type and CRC around the data of a chunk
  Overhead = 12;

{ TPngStamp }

function TPngStamp.ReadLong(const AData: RawByteString; APos: Integer): Cardinal;
begin
  Result := 0;
  for var i := 0 to 3 do
    Result := (Result shl 8) or Ord(AData[APos + i]);
end;

function TPngStamp.Long(AValue: Cardinal): RawByteString;
begin
  SetLength(Result, 4);
  for var i := 0 to 3 do
    Result[4 - i] := AnsiChar((AValue shr (8 * i)) and $FF);
end;

function TPngStamp.Crc(const AData: RawByteString): Cardinal;
begin
  Result := crc32(crc32(0, nil, 0), PByte(PAnsiChar(AData)), Length(AData));
end;

function TPngStamp.Find(const APng: RawByteString): Integer;
begin
  if Copy(APng, 1, Length(Signature)) <> Signature then
    raise EBrandError.Create('not a PNG file');
  var P := Length(Signature) + 1;
  while P + Overhead - 1 <= Length(APng) do
  begin
    var Size := ReadLong(APng, P);
    if (Copy(APng, P + 4, 4) = 'tEXt') and (Copy(APng, P + 8, Length(Keyword)) = Keyword) then
      exit(P);
    P += Size + Overhead;
  end;
  Result := 0;
end;

function TPngStamp.Stamp(const APng: RawByteString; const AVersion: string): RawByteString;
begin
  var Clean := APng;
  var Old := Find(Clean);
  if Old > 0 then
    Delete(Clean, Old, ReadLong(Clean, Old) + Overhead);
  var Data: RawByteString := Keyword + AVersion;
  var Body: RawByteString := 'tEXt' + Data;
  // before the IEND chunk, which has no data
  Insert(Long(Length(Data)) + Body + Long(Crc(Body)), Clean, Length(Clean) - Overhead + 1);
  Result := Clean;
end;

function TPngStamp.ReadVersion(const APng: RawByteString): string;
begin
  Result := '';
  var P := Find(APng);
  if P = 0 then exit;
  var Size := ReadLong(APng, P);
  var Body := Copy(APng, P + 4, Size + 4);
  if Crc(Body) <> ReadLong(APng, P + 8 + Size) then exit;
  Result := Copy(Body, 5 + Length(Keyword), Size - Length(Keyword));
end;

end.
