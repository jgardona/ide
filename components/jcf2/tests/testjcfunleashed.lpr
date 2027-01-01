program testjcfunleashed;
{ Formats every program in samples/ and checks that the formatter accepts it,
  changes only white space and letter case outside string literals, and gives
  the same text when run again. The formatted files are written to the output
  directory, where run.sh compiles them.

  Usage: testjcfunleashed <samples> <settings file> <output directory> }
{$mode unleashed}
uses
  Classes, SysUtils, System.UITypes, Converter, ConvertTypes, JcfSettings,
  JcfUiTools, ParseTreeNode;

type
  // the formatter asks for a user interface; this one shows nothing
  TQuietUI = class(TJcfUIBase)
    procedure UpdateGUI(aCounter: integer = 0; aUpdateInterval: integer = 512); override;
    function MessageDlgUI(const aMessage: ShortString): TModalResult; override;
    procedure ShowErrorMessageUI(const aMessage: ShortString); override;
    procedure SetWaitCursorUI; override;
    procedure RestoreCursorUI; override;
    procedure ShowParseTreeUI(const pcRoot: TParseTreeNode); override;
    function OpenDocumentUI(const aPath: ShortString): boolean; override;
  end;

  TMessages = class
    Last: string;
    procedure Add(const psUnit, psMessage: string;
      const peMessageType: TStatusMessageType; const piY, piX: integer);
  end;

procedure TQuietUI.UpdateGUI(aCounter, aUpdateInterval: integer);
begin
end;

function TQuietUI.MessageDlgUI(const aMessage: ShortString): TModalResult;
begin
  result := mrOk;
end;

procedure TQuietUI.ShowErrorMessageUI(const aMessage: ShortString);
begin
end;

procedure TQuietUI.SetWaitCursorUI;
begin
end;

procedure TQuietUI.RestoreCursorUI;
begin
end;

procedure TQuietUI.ShowParseTreeUI(const pcRoot: TParseTreeNode);
begin
end;

function TQuietUI.OpenDocumentUI(const aPath: ShortString): boolean;
begin
  result := false;
end;

procedure TMessages.Add(const psUnit, psMessage: string;
  const peMessageType: TStatusMessageType; const piY, piX: integer);
begin
  Last := 'line ' + IntToStr(piY) + ': ' + StringReplace(psMessage, LineEnding, ' ', [rfReplaceAll]);
end;

// the text without white space and in lower case, string literals untouched
function Significant(const s: string): string;
begin
  result := '';
  var i := 1;
  var quote := #0;
  while i <= Length(s) do begin
    if quote <> #0 then begin
      result := result + s[i];
      if s[i] = quote then quote := #0;
    end else if s[i] in ['''', '`'] then begin
      quote := s[i];
      result := result + s[i];
    end else if s[i] > ' ' then
      result := result + LowerCase(s[i]);
    inc(i);
  end;
end;

function Format(const Source: string; Messages: TMessages; out Output: string): boolean;
begin
  var c := TConverter.Create;
  defer c.Free;
  c.OnStatusMessage := @Messages.Add;
  c.InputCode := Source;
  c.Convert;
  result := not c.ConvertError;
  Output := '';
  if result then Output := c.OutputCode;
end;

function Check(const FileName, OutDir: string): string;
begin
  var lines := TStringList.Create;
  var messages := TMessages.Create;
  defer begin
    lines.Free;
    messages.Free;
  end;
  lines.LoadFromFile(FileName);
  var source := lines.Text;
  var first, second: string;
  if not Format(source, messages, first) then exit(messages.Last);
  if Significant(first) <> Significant(source) then exit('the code was changed');
  // samples/<name>.expected, when present, fixes the layout of the result
  var expected := ChangeFileExt(FileName, '.expected');
  if FileExists(expected) then begin
    lines.LoadFromFile(expected);
    if TrimRight(first) <> TrimRight(lines.Text) then
      exit('unexpected layout:' + LineEnding + first);
  end;
  if not Format(first, messages, second) then exit('second pass: ' + messages.Last);
  if first <> second then exit('second pass gives different text');
  lines.Text := first;
  lines.SaveToFile(IncludeTrailingPathDelimiter(OutDir) + ExtractFileName(FileName));
  result := '';
end;

begin
  SetJcfUiClass(TQuietUI.Create);
  FormattingSettings.ReadFromFile(ParamStr(2), true);
  var found: TSearchRec;
  var names := TStringList.Create;
  defer names.Free;
  if FindFirst(IncludeTrailingPathDelimiter(ParamStr(1)) + '*.pas', faAnyFile, found) = 0 then begin
    repeat
      names.Add(found.Name);
    until FindNext(found) <> 0;
    FindClose(found);
  end;
  names.Sort;
  var failed := 0;
  for var name in names do begin
    var problem := Check(IncludeTrailingPathDelimiter(ParamStr(1)) + name, ParamStr(3));
    if problem = '' then writeln('pass: ', name)
    else begin
      writeln('FAIL: ', name, ': ', problem);
      inc(failed);
    end;
  end;
  writeln(names.Count, ' samples, ', failed, ' failed');
  if (failed > 0) or (names.Count = 0) then ExitCode := 1;
end.
