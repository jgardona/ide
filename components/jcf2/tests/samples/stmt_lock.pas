{$mode unleashed}
program stmt_lock;

uses
  SysUtils;

var
  n, m: integer;

begin
  lock do
    inc(n);
  lock(n) do begin
    inc(n);
  end;
  lock(n, m) do
    inc(m);
  trylock do
    inc(n)
  else
    inc(m);
  trylock(n) wait 100 do
    inc(n)
  else
    inc(m);
end.
