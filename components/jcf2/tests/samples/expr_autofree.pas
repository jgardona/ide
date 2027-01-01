{$mode unleashed}
program expr_autofree;

uses
  SysUtils, Classes;

var
  s: TStringList;

begin
  var a := autofree TStringList.Create;
  s := autofree TStringList.Create;
  with var b := autofree TStringList.Create do
    b.Add(a.Text);
end.
