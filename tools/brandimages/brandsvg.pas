unit BrandSvg;
{ Puts the version number into the source art, using the digit paths the art
  carries itself, so no font is needed. }

{$mode unleashed}

interface

uses
  Classes, SysUtils;

type
  EBrandError = class(Exception);

  { TBrandComposer }

  TBrandComposer = class
  private
    FSvg: string;
    function Advance(const AGlyph: string): Integer;
    function GlyphName(AChar: Char): string;
  public
    // replaces the version marker with the glyphs of "v" + AVersion
    function Compose(const ASvg, AVersion: string): string;
  end;

implementation

const
  Marker = '<!--VERSION-->';
  // baseline of the version in the 900x600 art; glyphs are 100 units high
  Placement = 'translate(52 560) scale(0.28)';

{ TBrandComposer }

function TBrandComposer.GlyphName(AChar: Char): string;
begin
  case AChar of
    '0'..'9', 'v': Result := 'glyph-' + AChar;
    '.': Result := 'glyph-dot';
  else
    raise EBrandError.Create('no glyph for "' + AChar + '"');
  end;
end;

function TBrandComposer.Advance(const AGlyph: string): Integer;
const
  Attribute = 'data-advance="';
begin
  var Found := Pos('id="' + AGlyph + '"', FSvg);
  if Found = 0 then
    raise EBrandError.Create('the art has no ' + AGlyph);
  var First := Found;
  while (First > 1) and (FSvg[First] <> '<') do Dec(First);
  var Tag := Copy(FSvg, First, Pos('>', FSvg, Found) - First);
  var Value := Pos(Attribute, Tag);
  if Value = 0 then
    raise EBrandError.Create(AGlyph + ' has no data-advance');
  Inc(Value, Length(Attribute));
  Result := StrToInt(Copy(Tag, Value, Pos('"', Tag, Value) - Value));
end;

function TBrandComposer.Compose(const ASvg, AVersion: string): string;
begin
  FSvg := ASvg;
  if Pos(Marker, ASvg) = 0 then
    raise EBrandError.Create('the art has no ' + Marker);
  var Group := '<g transform="' + Placement + '">';
  var X := 0;
  for var Ch in 'v' + AVersion do
  begin
    var Name := GlyphName(Ch);
    Group += '<use href="#' + Name + '" x="' + IntToStr(X) + '"/>';
    Inc(X, Advance(Name));
  end;
  Result := StringReplace(ASvg, Marker, Group + '</g>', []);
end;

end.
