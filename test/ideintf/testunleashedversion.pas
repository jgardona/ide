unit TestUnleashedVersion;

{$mode unleashed}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type

  { TTestUnleashedVersion }

  TTestUnleashedVersion = class(TTestCase)
  published
    procedure VersionIsMajorMinorPatch;
  end;

implementation

const
  Version = {$I ../../ide/packages/ideconfig/unleashedversion.inc};

{ TTestUnleashedVersion }

procedure TTestUnleashedVersion.VersionIsMajorMinorPatch;
var
  Parts: TStringArray;
  Part: string;
begin
  Parts := string(Version).Split(['.']);
  AssertEquals('number of parts in ' + Version, 3, Length(Parts));
  for Part in Parts do
    // rejects empty parts, signs, spaces and leading zeros
    AssertEquals('part of ' + Version, Part, IntToStr(StrToIntDef(Part, 0)));
end;

initialization
  RegisterTest(TTestUnleashedVersion);

end.
