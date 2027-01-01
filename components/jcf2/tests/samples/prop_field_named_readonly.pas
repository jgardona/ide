{$mode unleashed}
program prop_field_named_readonly;

uses
  SysUtils;

type
  TDevice = class
  private
    FValue: integer;
  public
    property value: integer read FValue;
  private
    readonly: boolean;
  end;

begin
end.
