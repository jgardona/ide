{$mode unleashed}
program prop_writeonly;

uses
  SysUtils;

type
  TDevice = class
    property secret: string; writeonly;
  end;

begin
end.
