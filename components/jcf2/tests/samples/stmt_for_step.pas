{$mode unleashed}
program stmt_for_step;

uses
  SysUtils;

var
  i, step: integer;

begin
  step := 3;
  for i := 1 to 10 step 2 do
    writeln(i);
  for i := 20 downto 1 step step do
    writeln(i);
  for i := 1 to step do
    writeln(i);
  for var k := 0 to step step 1 do begin
    writeln(k);
  end;
end.
