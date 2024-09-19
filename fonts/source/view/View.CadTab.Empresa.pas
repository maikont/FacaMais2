unit View.CadTab.Empresa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, Vcl.Menus, Data.DB,
  System.ImageList, Vcl.ImgList, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls,
  Vcl.DBCtrls, Vcl.Buttons, Vcl.ComCtrls, JvExMask, JvToolEdit, JvDBControls;

type
  TViewCadTabEmpresa = class(TViewBaseDBCad)
    pageEmpresa: TPageControl;
    tabCadastro: TTabSheet;
    dbeditNOME: TDBEdit;
    dbeditID_EMPRESA_GRUPO: TDBEdit;
    dbcheckboxINATIVO: TDBCheckBox;
    labelID_EMPRESA_GRUPO: TLabel;
    labelNOME: TLabel;
    labelFANTASIA: TLabel;
    labelSIGLA: TLabel;
    labelCNPJ: TLabel;
    labelIE: TLabel;
    labelID_ENQUADRAMENTO: TLabel;
    labelDATA_FUNDACAO: TLabel;
    labelLOOGRADOURO: TLabel;
    labelNUMERO: TLabel;
    labelCOMPLEMENTO: TLabel;
    labelBAIRRO: TLabel;
    labelCEP: TLabel;
    labelID_CIDADE: TLabel;
    labelID_ESTADO: TLabel;
    labelID_PAIS: TLabel;
    dbtextTEL1_ROT: TDBText;
    dbtextTEL2_ROT: TDBText;
    dbtextTEL3_ROT: TDBText;
    labelEMAIL: TLabel;
    labelEMAIL_NFE: TLabel;
    labelEMAIL_PED: TLabel;
    editEMPRESA_GRUPO: TEdit;
    dbeditCNPJ: TDBEdit;
    dbeditIE: TDBEdit;
    dbeditDATA_FUNDACAO: TJvDBDateEdit;
    dbcomboboxID_ENQUADRAMENTO: TDBComboBox;
    dbeditFANTASIA: TDBEdit;
    DBEdit1: TDBEdit;
    dbeditLOGRADOURO: TDBEdit;
    dbeditNUMERO: TDBEdit;
    dbeditCOMPLEMENTO: TDBEdit;
    dbeditBAIRRO: TDBEdit;
    buttonConsultaCNPJ: TBitBtn;
    dbeditCEP: TDBEdit;
    dbeditID_CIDADE: TDBEdit;
    editCIDADE: TEdit;
    dbeditID_ESTADO: TDBEdit;
    editESTADO: TEdit;
    dbeditID_PAIS: TDBEdit;
    editPAIS: TEdit;
    dbeditTEL1_NUM: TDBEdit;
    dbeditTEL2_NUM: TDBEdit;
    dbeditTEL3_NUM: TDBEdit;
    dbeditEMAIL: TDBEdit;
    dbeditEMAIL_NFE: TDBEdit;
    dbeditEMAIL_PED: TDBEdit;
    tabOpcoes: TTabSheet;
    groupOpcoesOrcamento: TGroupBox;
    labelORCAMENTO_PASTA: TLabel;
    dbeditORCAMENTO_PASTA: TDBEdit;
    labelORCAMENTO_FORMATO_NOME: TLabel;
    labelORCAMENTO_OBSER: TLabel;
    DBMemo1: TDBMemo;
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
  ViewCadTabEmpresa: TViewCadTabEmpresa;

implementation

uses
  Model.Entidade.Empresa,
  Tools4D.Router,
  Tools4D.Types;

{$R *.dfm}

{ TViewCadTabEmpresa }

procedure TViewCadTabEmpresa.ConfigFields;
begin
  inherited;
//  DataBase.Config(datasourceDB)
//    .Field(dbeditNOME,[flRequired])
//    .Field(dbcheckboxINATIVO,[flNull],'N');
end;

procedure TViewCadTabEmpresa.DoSetFocus;
begin
  inherited;
//  dbeditNOME.SetFocus;
end;

procedure TViewCadTabEmpresa.OnFormCreate;
begin
  FModelEntidade := TModelEmpresa.New(FConnection);
//  FControllerCad := TControllerCadEmpresaGrupo.New(FModelEntidade.DataSet);

  inherited;
end;

initialization
  RegisterClass(TViewCadTabEmpresa);

finalization
  UnRegisterClass(TViewCadTabEmpresa);

end.
