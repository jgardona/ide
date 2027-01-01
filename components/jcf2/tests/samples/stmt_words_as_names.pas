{$mode objfpc}{$H+}
program stmt_words_as_names;

uses
  SysUtils;

type
  TThing = class
    procedure lock;
    function match(v: integer): boolean;
  end;

procedure TThing.lock;
begin
end;

function TThing.match(v: integer): boolean;
begin
  result := v > 0;
end;

procedure defer;
begin
end;

var
  t: TThing;
  step: integer;

begin
  t := TThing.Create;
  defer;
  t.lock;
  t.match(1);
  step := 1;
  if t.match(step) then
    t.lock;
  with t do begin
    lock;
    match(2);
  end;
end.
