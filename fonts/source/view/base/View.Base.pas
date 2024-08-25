unit View.Base;

interface

uses
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.ImgList,
  Winapi.Messages,
  Winapi.Windows;

type
  TViewBase = class(TForm)
    BalloonHint: TBalloonHint;
    ImageHint: TImageList;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    FOpenning : Boolean;
  end;

var
  ViewBase: TViewBase;

implementation

{$R *.dfm}

procedure TViewBase.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Self.Release;
//  Self := nil;
end;

procedure TViewBase.FormCreate(Sender: TObject);
begin
  FOpenning := True;
end;

procedure TViewBase.FormShow(Sender: TObject);
begin
  FOpenning := False;
end;

end.
