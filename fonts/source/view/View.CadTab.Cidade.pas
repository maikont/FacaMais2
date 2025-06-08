unit View.CadTab.Cidade;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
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
  TViewCadTabCidade = class(TViewBaseDBCad)
    dbeditID_ESTADO: TDBEdit;
    dbeditID_MICRORREGIAO: TDBEdit;
    dbeditNOME: TDBEdit;
    dbeditNOME_COMPLETO: TDBEdit;
    editESTADO: TEdit;
    editMICROREGIAO: TEdit;
    groupCadastro: TGroupBox;
    labelID_ESTADO: TLabel;
    labelID_MICROREGIAO: TLabel;
    labelNOME: TLabel;
    labelNOME_COMPLETO: TLabel;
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
  ViewCadTabCidade: TViewCadTabCidade;

implementation

uses
  Controller.Cad.Comum,
  Controller.Cad.Cidade,
  Model.Entidade.Cidade,
  Helper,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabCidade }

procedure TViewCadTabCidade.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditID_ESTADO,[flRequired])
    .Field(dbeditID_MICRORREGIAO)
    .Field(dbeditNOME,[flRequired])
    .Field(dbeditNOME_COMPLETO,[flReadOnly]);
end;

procedure TViewCadTabCidade.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewCadTabCidade.OnFormCreate;
begin
  FModelEntidade := TModelCidade.New(FConnection);
  FControllerCad := TControllerCadCidade.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadTabCidade);

finalization
  UnRegisterClass(TViewCadTabCidade);

end.
