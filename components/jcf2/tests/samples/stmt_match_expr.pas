{$mode unleashed}
program stmt_match_expr;

uses
  SysUtils;

var
  x: integer;

begin
  var a := match x of
    1: 'one';
    _: 'other';
  end;
  var b := match
    x > 100: 'big';
  otherwise
    'small'
  end;
  writeln(a, b);
end.
