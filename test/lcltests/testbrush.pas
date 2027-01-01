unit TestBrush;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, TestGlobals, Graphics;

type

  { TTestBrush }

  TTestBrush = class(TTestCase)
  published
    procedure TestPatternOfRecreatedBitmap;
  end;

implementation

{ A new bitmap can get the handle of a freed one. The brush must paint the
  pixels of the new bitmap, not those the handle stood for before. }
procedure TTestBrush.TestPatternOfRecreatedBitmap;
const
  Colors: array[0..2] of TColor = (clRed, clLime, clBlue);
var
  Target, Pattern: TBitmap;
  i: Integer;
begin
  Target := TBitmap.Create;
  try
    Target.SetSize(8, 8);
    for i := 0 to 99 do
    begin
      Pattern := TBitmap.Create;
      try
        Pattern.SetSize(2, 2);
        Pattern.Canvas.Brush.Color := Colors[i mod 3];
        Pattern.Canvas.FillRect(0, 0, 2, 2);
        Target.Canvas.Brush.Style := bsImage;
        Target.Canvas.Brush.Bitmap := Pattern;
        Target.Canvas.FillRect(0, 0, 8, 8);
        Target.Canvas.Brush.Style := bsSolid;
        AssertEquals('round ' + IntToStr(i), ColorToString(Colors[i mod 3]),
          ColorToString(Target.Canvas.Pixels[3, 3]));
      finally
        Pattern.Free;
      end;
    end;
  finally
    Target.Free;
  end;
end;

initialization
  AddToLCLTestSuite(TTestBrush);

end.
