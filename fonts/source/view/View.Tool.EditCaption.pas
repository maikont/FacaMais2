unit View.Tool.EditCaption;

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
  Vcl.ImgList,
  Vcl.StdCtrls,
  View.Base;

type
  iViewToolEditCaption = interface
  ['{3DE4835D-1010-4BE0-9927-9F1BA9741685}']
    function ChangeCaption(ACaption: string): string;
  end;

  TViewToolEditCaption = class(TViewBase, iViewToolEditCaption)
    editCaption: TEdit;
    grouEditCaption: TGroupBox;
    labelCaption: TLabel;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure OnKeyEscape;
    procedure OnKeyReturn;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    class function New(AOwner: TComponent): iViewToolEditCaption;
    function ChangeCaption(ACaption: string): string;
  end;

var
  ViewToolEditCaption: TViewToolEditCaption;

implementation

uses
  System.MyUtils;

{$R *.dfm}

{ TViewToolEditCaption }

constructor TViewToolEditCaption.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

function TViewToolEditCaption.ChangeCaption(ACaption: string): string;
begin
  Result := ACaption;
  editCaption.SetFocus;
  Self.ShowModal;
  if Self.ModalResult = mrOk then
    Result := editCaption.Text;
end;

procedure TViewToolEditCaption.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_ESCAPE: OnKeyEscape;
    VK_RETURN: OnKeyReturn;
  end;
end;

class function TViewToolEditCaption.New(AOwner: TComponent): iViewToolEditCaption;
begin
  Result := Self.Create(AOwner);
end;

procedure TViewToolEditCaption.OnKeyEscape;
begin
  Self.Close;
end;

procedure TViewToolEditCaption.OnKeyReturn;
begin
  if editCaption.Text <> '' then
    Self.ModalResult := mrOk
  else
    MyMessage.Error('Editar legenda','Nenhum valor inserido!' +sLineBreak
      +'Você deve inserir um valor no campo Legenda para continuar.');
end;

end.
