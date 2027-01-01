program waylandpopup;
{ Shows the windows the IDE places at the caret: the completion list and a hint.
  run.sh reads the Wayland protocol log and checks that each one is a popup at
  the requested place. The program itself checks keyboard and closing, and
  exits with status 1 if one of those checks fails. }
{$mode unleashed}
uses cthreads, Interfaces, Classes, SysUtils, Forms, Controls, ExtCtrls,
  StdCtrls, LMessages, SynEdit, SynCompletion, qt6, qtwidgets;
type
  TProbe = class
    Main: TForm;
    Editor: TSynEdit;
    Other: TButton;
    Completion: TSynCompletion;
    Hint: THintWindow;
    Step: integer;
    Failed: boolean;
    procedure Tick(Sender: TObject);
    procedure Check(Ok: boolean; const Name: string);
    procedure ShowCompletion;
    function CaretPoint: TPoint;
  end;

procedure Mark(const Name: string);
begin
  writeln(StdErr,'PROBE ',Name);
  Flush(StdErr);
end;

procedure TProbe.Check(Ok: boolean; const Name: string);
begin
  if Ok then writeln('pass: ',Name)
  else begin
    writeln('FAIL: ',Name);
    Failed:=true;
  end;
  Flush(Output);
end;

function TProbe.CaretPoint: TPoint;
begin
  Result:=Main.ClientToScreen(Classes.Point(100,150));
end;

procedure TProbe.ShowCompletion;
begin
  var p:=CaretPoint;
  Completion.Execute('',p.x,p.y);
end;

procedure TProbe.Tick(Sender: TObject);
begin
  inc(Step);
  case Step of
    1: begin
      Mark('completion');
      ShowCompletion;
    end;
    2: begin
      Check(QWidget_keyboardGrabber()=TQtWidget(Completion.TheForm.Handle).Widget,
        'completion list receives the keyboard');
      Completion.Deactivate;
      Check(QWidget_keyboardGrabber()=nil,'closing it releases the keyboard');
      Mark('hint');
      Hint:=THintWindow.Create(Main);
      var p:=CaretPoint;
      Hint.ActivateHint(Classes.Rect(p.x,p.y,p.x+200,p.y+40),'parameters');
    end;
    3: begin
      Mark('completion-again');
      Hint.Hide;
      ShowCompletion;
    end;
    4: begin
      // a click on another control of the window closes the list
      // what the widgetset calls for a real click, before the control gets it
      var Msg: TLMessage;
      FillChar(Msg,SizeOf(Msg),0);
      Msg.Msg:=LM_LBUTTONDOWN;
      NotifyApplicationUserInput(Other,Msg);
      Check(not Completion.TheForm.Visible,'a click elsewhere closes the list');
    end;
    5: begin
      ShowCompletion;
    end;
    6: begin
      Application.IntfAppDeactivate;
      Check(not Completion.TheForm.Visible,
        'switching to another application closes the list');
    end;
    7: begin
      ShowCompletion;
    end;
    8: begin
      Mark('hint-over-completion');
      var p:=CaretPoint;
      Hint.ActivateHint(Classes.Rect(p.x,p.y,p.x+200,p.y+40),'parameters');
    end;
    9: begin
      // the list closes while the newer popup is still open
      Completion.Deactivate;
    end;
    10: begin
      Hint.Hide;
    end;
    11: begin
      Mark('done');
      if Failed then ExitCode:=1;
      Application.Terminate;
    end;
  end;
end;

begin
  Application.Initialize;
  var o:=TProbe.Create;
  Application.CreateForm(TForm,o.Main);
  o.Main.SetBounds(50,50,800,600);
  o.Editor:=TSynEdit.Create(o.Main);
  o.Editor.Parent:=o.Main;
  o.Editor.SetBounds(0,0,600,600);
  o.Other:=TButton.Create(o.Main);
  o.Other.Parent:=o.Main;
  o.Other.SetBounds(650,20,100,30);
  o.Completion:=TSynCompletion.Create(o.Main);
  o.Completion.Editor:=o.Editor;
  o.Completion.ItemList.CommaText:='BtnStart,btNext';
  var t:=TTimer.Create(o.Main);
  t.Interval:=700;
  t.OnTimer:=@o.Tick;
  Application.Run;
end.
