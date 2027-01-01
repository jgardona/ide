{$mode unleashed}
program prop_initializer;

uses
  SysUtils;

type
  TConfig = class
    property host: string = 'local host';
    property port: integer = 8080;
    property tag: string = 'x'; readonly;
  end;

begin
end.
