unit View.CadTab.Microrregiao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, System.Actions,
  Vcl.ActnList, Vcl.Menus, Data.DB, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls;

type
  TViewCadTabMicrorregiao = class(TViewBaseDBCad)
    tabCadastro: TTabSheet;
    groupCadastro: TGroupBox;
    labelNOME: TLabel;
    labelREGIAO: TLabel;
    dbeditNOME: TDBEdit;
    dbeditID_REGIAO: TDBEdit;
    editREGIAO: TEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  protected
    { Protected declarations }
    procedure OnFormCreate; override;
    procedure ConfigFields; override;
    procedure DoSetFocus; override;
  end;

var
  ViewCadTabMicrorregiao: TViewCadTabMicrorregiao;

implementation

uses
  Controller.Cad.Comum,
  Controller.Cad.RegiaoMicrorregiao,
  Model.Entidade.RegiaoMicrorregiao,
  System.MyUtils,
  System.StrUtils,
  Tools4D,
  Tools4D.Router,
  Tools4D.Types;

{$R *.dfm}

{ TViewCadTabMicrorregiao }

procedure TViewCadTabMicrorregiao.ConfigFields;
begin
  inherited;

end;

procedure TViewCadTabMicrorregiao.DoSetFocus;
begin
  inherited;

end;

procedure TViewCadTabMicrorregiao.OnFormCreate;
begin
  FModelEntidade := TModelRegiaoMicrorregiao.New(FConnection);
  FControllerCad := TControllerCadRegiaoMicrorregiao.New(FModelEntidade.DataSet);

  inherited;
end;

initialization
  RegisterClass(TViewCadTabMicrorregiao);

finalization
  UnRegisterClass(TViewCadTabMicrorregiao);

end.
