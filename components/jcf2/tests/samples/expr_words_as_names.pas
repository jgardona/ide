{$mode objfpc}{$H+}
program expr_words_as_names;

uses
  SysUtils;

var
  async, await, autofree, sync, future: integer;

procedure Q(a, b: integer);
begin
end;

begin
  async := 1;
  await := async + 1;
  autofree := await;
  sync := autofree div 2;
  future := sync and async;
  Q(await, async);
  if await in [1, 2] then
    Q(sync, future);
  case async of
    1: Q(autofree, await);
  end;
end.
