unit View.Tab.Regiao;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Data.DB,
  System.Actions,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.ActnList,
  Vcl.Buttons,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.DBCtrls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.ImgList,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,
  View.Base.DB.Cad;

type
  TViewTabRegiao = class(TViewBaseDBCad)
    dbeditNOME: TDBEdit;
    groupboxCadastro: TGroupBox;
    labelNOME: TLabel;
    tabCadastro: TTabSheet;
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
  ViewTabRegiao: TViewTabRegiao;

implementation

uses
  Controller.Tab.Regiao,
  Model.Entidade.Regiao,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabRegiao }

procedure TViewTabRegiao.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditNOME,[flRequired]);
end;

procedure TViewTabRegiao.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewTabRegiao.OnFormCreate;
begin
  FModelEntidade := TModelRegiao.New(FConnection);
  FControllerCad := TControllerCadRegiao.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewTabRegiao);

finalization
  UnRegisterClass(TViewTabRegiao);

end.
