{$mode unleashed}
program prop_readonly;

uses
  SysUtils;

type
  TDevice = class abstract
  private
    class var FTotal: integer;
  public
    property tag: string; readonly;
    property active: boolean; readonly;
    class property total: integer read FTotal;
  end;

begin
end.
