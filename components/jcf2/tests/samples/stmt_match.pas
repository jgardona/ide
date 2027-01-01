{$mode unleashed}
program stmt_match;

uses
  SysUtils;

var
  x: integer;
  s: string;

begin
  match x of
    1: writeln('one');
    2, 3: writeln('few');
    4..9: writeln('more');
    _: writeln('other');
  end;
  match s of
    'a': writeln(1);
  else
    writeln(2);
    writeln(3);
  end;
  match
    x > 100: writeln('big');
    x > 10: begin
      writeln('medium');
    end;
    _: writeln('small');
  end;
  match all x of
    5: writeln(5);
    _: writeln(0);
  end;
  writeln(x);
end.
