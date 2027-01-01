{$mode unleashed}
program str_multiline;

uses
  SysUtils;

const
  BANNER =
`====  IF x THEN  ====
   begin   end
=====`;
  EMPTY = ``;
  ONE = `single  'quoted'  line`;
  TRIPLE = '''
    IF   x
      then
    ''';

begin
  writeln(BANNER, EMPTY, ONE, TRIPLE);
end.
