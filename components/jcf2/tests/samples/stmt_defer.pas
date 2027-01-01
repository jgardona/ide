{$mode unleashed}
program stmt_defer;

uses
  SysUtils;

begin
  defer writeln(1);
  defer begin
    writeln(2);
    writeln(3);
  end;
  if ParamCount > 0 then begin
    defer writeln(4);
    writeln(5);
  end;
end.
