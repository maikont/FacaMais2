unit View.Fundo;

interface

uses
  System.Classes,
  System.SysUtils,
  System.Variants,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.Forms,
  Vcl.Graphics,
  Winapi.Messages,
  Winapi.Windows;

type
  TViewFundo = class(TForm)
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    FWindowState : TWindowState;
    FLeft   : Integer;
    FTop    : Integer;
    FHeight : Integer;
    FWidth  : Integer;
    procedure AlignWithMainForm;
    procedure SetValueAligment;
  end;

var
  ViewFundo: TViewFundo;

implementation

uses
  View.Principal;

{$R *.dfm}

{ TViewFundo }

procedure TViewFundo.AlignWithMainForm;
begin
  SetValueAligment;
  ViewFundo.WindowState := FWindowState;
  ViewFundo.Left        := FLeft;
  ViewFundo.Top         := FTop;
  ViewFundo.Height      := FHeight;
  ViewFundo.Width       := FWidth;
end;

procedure TViewFundo.FormCreate(Sender: TObject);
begin
  AlphaBlend      := True;
  AlphaBlendValue := 150;
  BorderStyle     := bsNone;
end;

procedure TViewFundo.FormShow(Sender: TObject);
begin
  AlignWithMainForm;
end;

procedure TViewFundo.SetValueAligment;
begin
  if ViewMain.Showing then
  begin
    FWindowState := wsNormal;
    FLeft        := ViewMain.Left;
    FTop         := ViewMain.Top;
    FHeight      := ViewMain.Height;
    FWidth       := ViewMain.Width-8;
  end
  else
  begin
    FWindowState := wsNormal;
    FLeft        := 0;
    FTop         := 0;
    FHeight      := Screen.Height;
    FWidth       := Screen.Width;
  end;
end;

end.
