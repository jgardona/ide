{$mode unleashed}
program expr_async;

uses
  SysUtils, Classes;

function add(a, b: integer): integer;
begin
  result := a + b;
end;

procedure log(const s: string);
begin
end;

function later: future of integer;
begin
  result := async add(1, 2);
end;

var
  n: integer;

begin
  var sum := async add(1, 3);
  var w: future := async begin
    n := n + 1;
  end;
  var h: future of integer := later;
  await w;
  n := await sum + await h;
  writeln(await sum);
  async log('done');
  async begin
    sync begin
      log('main');
    end;
    sync n := 2;
  end;
  async while not Cancelled do
    n := 0;
end.
