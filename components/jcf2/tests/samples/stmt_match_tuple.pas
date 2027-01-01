{$mode unleashed}
program stmt_match_tuple;

uses
  SysUtils;

var
  p: (integer, integer);

begin
  match p of
    (0, 0): writeln('origin');
    (0, _): writeln('y');
    _: writeln('other');
  end;
end.
