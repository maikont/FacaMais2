unit View.Base;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.ImgList;

type
  TViewBase = class(TForm)
    BalloonHint: TBalloonHint;
    ImageHint: TImageList;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ViewBase: TViewBase;

implementation

uses
  Tools4D.Router,
  View.Base.DB.Cad;

{$R *.dfm}

procedure TViewBase.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Self.Release;
end;

procedure TViewBase.FormCreate(Sender: TObject);
begin
  //
end;

procedure TViewBase.FormKeyPress(Sender: TObject; var Key: Char);
begin
  // utilizar tecla ENTER para pular para o próximo campo:
  if Key = #13 then
  begin
    Key := #0;
    Perform(WM_NEXTDLGCTL,0,0);
  end;
end;

procedure TViewBase.FormShow(Sender: TObject);
begin
  // não remover esta instrução:
  // formulário principal utiliza este evento para inicializar a aplicação
end;

end.
