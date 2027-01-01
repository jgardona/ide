{$mode unleashed}
program expr_out_var;

uses
  SysUtils;

procedure Q(out v: integer);
begin
  v := 1;
end;

procedure P(var a: integer; b: integer);
begin
end;

begin
  Q(var n);
  Q(var m: integer);
  P(var total := 100, n);
  Q(_);
  writeln(n + m + total);
end.
