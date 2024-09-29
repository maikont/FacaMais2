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
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    function IsDBForm: Boolean;
  public
    { Public declarations }
    FOpenning : Boolean;
    FContainerDock: TComponent;
    FContainerTab: TComponent;
  end;

var
  ViewBase: TViewBase;

implementation

uses
  Tools4D.Router,
  View.Base.DB.Cad,
  View.Principal;

{$R *.dfm}

procedure TViewBase.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Self.Release;
end;

procedure TViewBase.FormCreate(Sender: TObject);
begin
  FOpenning := True;
  FContainerDock := ViewMain.cardpanelPrincipal;
  FContainerTab := ViewMain.tabPrincipal;
end;

procedure TViewBase.FormShow(Sender: TObject);
begin
  FOpenning := False;
end;

function TViewBase.IsDBForm: Boolean;
var
  i: Integer;
  ATabCaption: string;
  Name: string;
begin
  Result := False;
  ATabCaption := Component.ActiveTabCaption(FContainerTab);
  for i := 0 to Pred(Screen.FormCount) do
  begin
    Name := Screen.Forms[i].Name;
    if (Screen.Forms[i].Caption = ATabCaption) and
       (Screen.Forms[i].InheritsFrom(TViewBaseDBCad))
    then
    begin
      Result := True;
      Break;
    end;
  end;
end;

end.
