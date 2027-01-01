{$mode unleashed}
program str_interpolated;

uses
  SysUtils;

begin
  var n := 255;
  var name := 'Alice';
  writeln($'Hello {name},   you   have {n} points');
  writeln($'hex = {n:%x}  {n:x4}|');
  writeln($'it''s {  IntToStr( n )  } and {UpperCase('a}b')} done');
  writeln($'{{not a hole}} {n}');
end.
