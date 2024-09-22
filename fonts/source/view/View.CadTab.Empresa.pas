unit View.CadTab.Empresa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, Vcl.Menus, Data.DB,
  System.ImageList, Vcl.ImgList, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls,
  Vcl.DBCtrls, Vcl.Buttons, Vcl.ComCtrls, JvExMask, JvToolEdit, JvDBControls;

type
  TViewCadTabEmpresa = class(TViewBaseDBCad)
    buttonConsultaCNPJ: TBitBtn;
    buttonLOGOTIPOClear: TBitBtn;
    buttonLOOGOTIPOSelect: TBitBtn;
    dbcheckboxINATIVO: TDBCheckBox;
    dbcomboboxID_ENQUADRAMENTO: TDBComboBox;
    dbeditBAIRRO: TDBEdit;
    dbeditCEP: TDBEdit;
    dbeditCNPJ: TDBEdit;
    dbeditCOMPLEMENTO: TDBEdit;
    dbeditDATA_FUNDACAO: TJvDBDateEdit;
    dbeditEMAIL: TDBEdit;
    dbeditEMAIL_NFE: TDBEdit;
    dbeditEMAIL_PED: TDBEdit;
    dbeditFANTASIA: TDBEdit;
    dbeditID_CIDADE: TDBEdit;
    dbeditID_EMPRESA_GRUPO: TDBEdit;
    dbeditID_ESTADO: TDBEdit;
    dbeditID_PAIS: TDBEdit;
    dbeditIE: TDBEdit;
    dbeditLOGRADOURO: TDBEdit;
    dbeditNOME: TDBEdit;
    dbeditNUMERO: TDBEdit;
    dbeditORCAMENTO_FMT_NOME: TDBEdit;
    dbeditORCAMENTO_PASTA: TDBEdit;
    dbeditSIGLA: TDBEdit;
    dbeditTEL1_NUM: TDBEdit;
    dbeditTEL2_NUM: TDBEdit;
    dbeditTEL3_NUM: TDBEdit;
    dbimageLOGOTIPO: TDBImage;
    dbmemoORCAMENTO_OBSER: TDBMemo;
    dbtextTEL1_ROT: TDBText;
    dbtextTEL2_ROT: TDBText;
    dbtextTEL3_ROT: TDBText;
    editCIDADE: TEdit;
    editEMPRESA_GRUPO: TEdit;
    editESTADO: TEdit;
    editPAIS: TEdit;
    groupCadastro: TGroupBox;
    groupOpcoesOrcamento: TGroupBox;
    labelBAIRRO: TLabel;
    labelCEP: TLabel;
    labelCNPJ: TLabel;
    labelCOMPLEMENTO: TLabel;
    labelDATA_FUNDACAO: TLabel;
    labelEMAIL: TLabel;
    labelEMAIL_NFE: TLabel;
    labelEMAIL_PED: TLabel;
    labelFANTASIA: TLabel;
    labelID_CIDADE: TLabel;
    labelID_EMPRESA_GRUPO: TLabel;
    labelID_ENQUADRAMENTO: TLabel;
    labelID_ESTADO: TLabel;
    labelID_PAIS: TLabel;
    labelIE: TLabel;
    labelLOGOTIPO: TLabel;
    labelLOOGRADOURO: TLabel;
    labelNOME: TLabel;
    labelNUMERO: TLabel;
    labelORCAMENTO_FORMATO_NOME: TLabel;
    labelORCAMENTO_OBSER: TLabel;
    labelORCAMENTO_PASTA: TLabel;
    labelSIGLA: TLabel;
    pageEmpresa: TPageControl;
    panelOpcoesA: TPanel;
    tabCadastro: TTabSheet;
    tabOpcoes: TTabSheet;
    buttonOpenFolder: TBitBtn;
    procedure dbtextTEL1_ROTDblClick(Sender: TObject);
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
  System.MyUtils,
  Model.Entidade.Empresa,
  Tools4D.Router,
  Tools4D.Types, View.Tool.EditCaption;

{$R *.dfm}

{ TViewCadTabEmpresa }

procedure TViewCadTabEmpresa.ConfigFields;
begin
  inherited;
  DataBase.Config(datasourceDB)
    .Field(dbcheckboxINATIVO,[flNull],'N')
    .Field(dbcomboboxID_ENQUADRAMENTO,[flRequired])
    .Field(dbeditBAIRRO)
    .Field(dbeditCEP)
    .Field(dbeditCNPJ,[flRequired])
    .Field(dbeditCOMPLEMENTO)
    .Field(dbeditDATA_FUNDACAO)
    .Field(dbeditEMAIL)
    .Field(dbeditEMAIL_NFE)
    .Field(dbeditEMAIL_PED)
    .Field(dbeditFANTASIA)
    .Field(dbeditID_CIDADE,[flRequired])
    .Field(dbeditID_EMPRESA_GRUPO,[flRequired])
    .Field(dbeditID_ESTADO,[flRequired])
    .Field(dbeditID_PAIS,[flRequired])
    .Field(dbeditIE)
    .Field(dbeditLOGRADOURO)
    .Field(dbeditNOME,[flRequired])
    .Field(dbeditNUMERO)
//    .Field(dbeditORCAMENTO_FMT_NOME)
    .Field(dbeditORCAMENTO_PASTA)
    .Field(dbeditSIGLA)
    .Field(dbeditTEL1_NUM)
    .Field(dbeditTEL2_NUM)
    .Field(dbeditTEL3_NUM)
    .Field(dbimageLOGOTIPO)
    .Field(dbmemoORCAMENTO_OBSER)
    .Field(dbtextTEL1_ROT)
    .Field(dbtextTEL2_ROT)
    .Field(dbtextTEL3_ROT);
end;

procedure TViewCadTabEmpresa.dbtextTEL1_ROTDblClick(Sender: TObject);
begin
  inherited;
  //  altera o rótulo do telefone:
  if Database.InEditModes(FModelEntidade.DataSet) then
    with TDBText(Sender) do
    begin
      Field.AsString := TViewToolEditCaption.New(Self).ChangeCaption(Field.AsString);
    end
  else
    MyMessage.Atencao(Self.Caption,'O formulário não está em modo de edição!');
end;

procedure TViewCadTabEmpresa.DoSetFocus;
begin
  inherited;
  pageEmpresa.ActivePageIndex := 0;
  dbeditNOME.SetFocus;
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
