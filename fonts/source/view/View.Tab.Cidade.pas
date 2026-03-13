unit View.Tab.Cidade;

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
  TViewTabCidade = class(TViewBaseDBCad)
    dbeditID_ESTADO: TDBEdit;
    dbeditID_MICROREGIAO: TDBEdit;
    dbeditNOME: TDBEdit;
    editESTADO: TEdit;
    editMICROREGIAO: TEdit;
    groupCadastro: TGroupBox;
    labelID_ESTADO: TLabel;
    labelID_MICROREGIAO: TLabel;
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
  ViewTabCidade: TViewTabCidade;

implementation

uses
  Controller.Cad.Comum,
  Controller.Tab.Cidade,
  Model.Entidade.Cidade,
  Helper,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabCidade }

procedure TViewTabCidade.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditID_ESTADO,[flRequired])
    .Field(dbeditNOME,[flRequired]);
end;

procedure TViewTabCidade.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewTabCidade.OnFormCreate;
begin
  FModelEntidade := TModelCidade.New(FConnection);
  FControllerCad := TControllerCadCidade.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewTabCidade);

finalization
  UnRegisterClass(TViewTabCidade);

end.
