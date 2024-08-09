unit View.CadTab.Pessoa;

interface

uses
  Data.DB,
  Entidade.PESSOA,
  JvDBControls,
  JvExMask,
  JvToolEdit,
  ormbr.container.dataset.interfaces,
  System.ImageList,
  System.SysUtils,
  System.Variants,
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
  Vcl.StdCtrls,
  View.Base.DB.Cad,
  Winapi.Messages,
  Winapi.Windows,
  System.Classes;

type
  TViewCadTabPessoa = class(TViewBaseDBCad)
    buttoonConsultaCNPJ: TBitBtn;
    dbcheckCLIENTE: TDBCheckBox;
    dbcheckCOLABORADOR: TDBCheckBox;
    dbcheckDesativado: TDBCheckBox;
    dbcheckEMPRESA_GRUPO: TDBCheckBox;
    dbcheckFORNECEDOR: TDBCheckBox;
    dbcheckGMAX: TDBCheckBox;
    dbcheckREPRESENTANTE: TDBCheckBox;
    dbcheckTRANSPORTADORA: TDBCheckBox;
    dbcomboENQUADRA_TRIBUTARIO: TDBComboBox;
    dbcomboNATUREZA_RELACAO: TDBComboBox;
    dbcomboTIPO_COBRANCA: TDBComboBox;
    dbcomboTIPO_FRETE: TDBComboBox;
    dbcomboTIPO_PESSOA: TDBComboBox;
    dbeditCNPJ_CPF: TDBEdit;
    dbeditCOBRANCA_DESCRICAO: TDBEdit;
    dbeditCODIGO: TDBEdit;
    dbeditCOMISSAO: TDBEdit;
    dbeditCONTA_CPA: TDBEdit;
    dbeditCONTA_FLX: TDBEdit;
    dbeditDATA_ATUALIZACAO: TDBEdit;
    dbeditDATA_CADASTRO: TDBEdit;
    dbeditDATA_FUNDACAO: TJvDBDateEdit;
    dbeditEMAIL: TDBEdit;
    dbeditEND_COBRA_BAIRRO: TDBEdit;
    dbeditEND_COBRA_CEP: TDBEdit;
    dbeditEND_COBRA_CIDADE: TDBEdit;
    dbeditEND_COBRA_CIDADE_IBGE: TDBEdit;
    dbeditEND_COBRA_COMPLEMENTO: TDBEdit;
    dbeditEND_COBRA_LOGRADOURO: TDBEdit;
    dbeditEND_COBRA_NUMERO: TDBEdit;
    dbeditEND_PRINC_BAIRRO: TDBEdit;
    dbeditEND_PRINC_CEP: TDBEdit;
    dbeditEND_PRINC_CIDADE: TDBEdit;
    dbeditEND_PRINC_CIDADE_IBGE: TDBEdit;
    dbeditEND_PRINC_COMPLEMENTO: TDBEdit;
    dbeditEND_PRINC_ESTADO: TDBEdit;
    dbeditEND_PRINC_ESTADO_SIGLA: TDBEdit;
    dbeditEND_PRINC_LOGRADOURO: TDBEdit;
    dbeditEND_PRINC_NUMERO: TDBEdit;
    dbeditEND_PRINC_PAIS: TDBEdit;
    dbeditEND_PRINC_PAIS_ID: TDBEdit;
    dbeditFAIXA: TDBEdit;
    dbeditFANTASIA: TDBEdit;
    dbeditID_COBRANCA: TDBEdit;
    dbeditID_COND_PGTO: TDBEdit;
    dbeditID_CONTA_CPA: TDBEdit;
    dbeditID_CONTA_FLX: TDBEdit;
    dbeditID_MERCADO: TDBEdit;
    dbeditID_NIVEL_FLX: TDBEdit;
    dbeditID_PAIS_GRADE: TDBEdit;
    dbeditID_REPRESENTANTE: TDBEdit;
    dbeditID_TRANSPORTADORA: TDBEdit;
    dbeditIE_RG: TDBEdit;
    dbeditMERCADO: TDBEdit;
    dbeditNIVEL_FLX: TDBEdit;
    dbeditPAIS_GRADE: TDBEdit;
    dbeditRAZAO_SOCIAL: TDBEdit;
    dbeditTELEFONE_1: TDBEdit;
    dbeditTELEFONE_2: TDBEdit;
    dbeditTELEFONE_3: TDBEdit;
    dbeditTELEFONE_4: TDBEdit;
    dbeditUSUARIO_ATUALIZACAO: TDBEdit;
    dbeditUSUARIO_CADASTRO: TDBEdit;
    editCondPagto: TEdit;
    editRepresentante: TEdit;
    editTransportadora: TEdit;
    groupCadastro: TGroupBox;
    groupEndCobranca: TGroupBox;
    groupRelacao: TGroupBox;
    groupSalvarEm: TGroupBox;
    labelBairro: TLabel;
    labelCEP: TLabel;
    labelCidade: TLabel;
    labelCNPJ: TLabel;
    labelCobranca: TLabel;
    labelCodigo: TLabel;
    labelComissao: TLabel;
    labelComplemento: TLabel;
    labelCondicaoPagamento: TLabel;
    labelContaCPA: TLabel;
    labelContaFLX: TLabel;
    labelDataAlt: TLabel;
    labelDataCad: TLabel;
    labelDataFundacao: TLabel;
    labelECobBairro: TLabel;
    labelECobCEP: TLabel;
    labelECobCidade: TLabel;
    labelECobComplemento: TLabel;
    labelECobEndereco: TLabel;
    labelECobNumero: TLabel;
    labelEmail: TLabel;
    labelEndereco: TLabel;
    labelEnquadramento: TLabel;
    labelEstado: TLabel;
    labelFaixa: TLabel;
    labelFantasia: TLabel;
    labelIE: TLabel;
    labelMercado: TLabel;
    labelNivelFLX: TLabel;
    labelNumero: TLabel;
    labelPais: TLabel;
    labelPaisGrade: TLabel;
    labelRazaoSocial: TLabel;
    labelRelacionamento: TLabel;
    labelRepresentante: TLabel;
    labelSavarEm: TLabel;
    labelTelefone: TLabel;
    labelTipo: TLabel;
    labelTipoCobranca: TLabel;
    labelTipoFrete: TLabel;
    labelTransportador: TLabel;
    labelUsuarioAlt: TLabel;
    labelUsuarioCad: TLabel;
    pagePessoa: TPageControl;
    panelCadCntrl: TPanel;
    panelCadComp: TPanel;
    panelCadDados: TPanel;
    panelCadLine01: TPanel;
    sheetCadastro: TTabSheet;
    sheetContato: TTabSheet;
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
    FPESSOA: IContainerDataSet<TPESSOA>;
  public
    { Public declarations }
  protected
    { Protected declarations }
    { <View.Base.DB> Metodos que devem ser implementados nos formulários herdados. (override) }
    procedure ConfigEntidade; override;
//    procedure ConfigEvents; override;
    procedure ConfigFields; override;
//    procedure ConfigLoadData; override;
//    procedure Connect; override;
//    procedure OnFormCreate; override;
//    procedure OnFormShow; override;
    { <View.Base.DB.Cad> Metodos que devem ser implementados nos formulários herdados. (override) }
//    function ApplyUpdates: Boolean; override;
//    function CanSave: Boolean; override;
//    procedure ActAlterar; override;
//    procedure ActCopiar; override;
//    procedure ActExcluir; override;
//    procedure ActIncluir; override;
//    procedure ActSalvar; override;
//    procedure ScrollTable(AActionScroll: string); override;
    procedure OpenTable; virtual;
  end;

var
  ViewCadTabPessoa: TViewCadTabPessoa;

implementation

uses
  dbConexao.Container.ORMBr,
  DelphiTools,
  DelphiTools.Types;

{$R *.dfm}

{ TViewCadTabPessoa }

procedure TViewCadTabPessoa.ConfigEntidade;
begin
  inherited;
  FPESSOA := TContainerORMBr<TPESSOA>.Create(FOrmConnection,FOrmTable);
end;

procedure TViewCadTabPessoa.ConfigFields;
begin
  inherited;
  ToolConfigField(datasourceDB)
    .Field(dbcheckCLIENTE,[flNull],'N')
    .Field(dbcheckCOLABORADOR,[flNull],'N')
    .Field(dbcheckEMPRESA_GRUPO,[flNull],'N')
    .Field(dbcheckFORNECEDOR,[flNull],'N')
    .Field(dbcheckGMAX,[flNull],'N')
    .Field(dbcheckREPRESENTANTE,[flNull],'N')
    .Field(dbcheckTRANSPORTADORA,[flNull],'N')
    .Field(dbcomboENQUADRA_TRIBUTARIO,[flRequired])
    .Field(dbcomboNATUREZA_RELACAO,[flRequired])
    .Field(dbcomboTIPO_COBRANCA,[flRequired])
    .Field(dbcomboTIPO_FRETE)
    .Field(dbcomboTIPO_PESSOA,[flRequired],'J')
    .Field(dbeditCNPJ_CPF,[flRequired])
    .Field(dbeditCOBRANCA_DESCRICAO,[flReadOnly])
    .Field(dbeditCadCodigo,'ID',[flReadOnly,flRequired])
    .Field(dbeditCODIGO,[flReadOnly,flRequired])
    .Field(dbeditCadNome,'RAZAO_SOCIAL',[flReadOnly,flRequired])
    .Field(dbeditCOMISSAO)
    .Field(dbeditCONTA_CPA)
    .Field(dbeditCONTA_FLX)
    .Field(dbeditDATA_ATUALIZACAO,[flReadOnly])
    .Field(dbeditDATA_CADASTRO,[flReadOnly])
    .Field(dbeditDATA_FUNDACAO)
    .Field(dbeditEMAIL)
    .Field(dbeditEND_COBRA_BAIRRO)
    .Field(dbeditEND_COBRA_CEP)
    .Field(dbeditEND_COBRA_CIDADE)
    .Field(dbeditEND_COBRA_CIDADE_IBGE)
    .Field(dbeditEND_COBRA_COMPLEMENTO)
    .Field(dbeditEND_COBRA_LOGRADOURO)
    .Field(dbeditEND_COBRA_NUMERO)
    .Field(dbeditEND_PRINC_BAIRRO)
    .Field(dbeditEND_PRINC_CEP)
    .Field(dbeditEND_PRINC_CIDADE)
    .Field(dbeditEND_PRINC_CIDADE_IBGE)
    .Field(dbeditEND_PRINC_COMPLEMENTO)
    .Field(dbeditEND_PRINC_ESTADO)
    .Field(dbeditEND_PRINC_ESTADO_SIGLA)
    .Field(dbeditEND_PRINC_LOGRADOURO)
    .Field(dbeditEND_PRINC_NUMERO)
    .Field(dbeditEND_PRINC_PAIS)
    .Field(dbeditEND_PRINC_PAIS_ID)
    .Field(dbeditFAIXA,[flReadOnly,flRequired])
    .Field(dbeditFANTASIA)
    .Field(dbeditID_COBRANCA)
    .Field(dbeditID_COND_PGTO)
    .Field(dbeditID_CONTA_CPA)
    .Field(dbeditID_CONTA_FLX)
    .Field(dbeditID_MERCADO)
    .Field(dbeditID_NIVEL_FLX)
    .Field(dbeditID_PAIS_GRADE)
    .Field(dbeditID_REPRESENTANTE)
    .Field(dbeditID_TRANSPORTADORA)
    .Field(dbeditIE_RG,[flRequired])
    .Field(dbeditMERCADO,[flRequired])
    .Field(dbeditNIVEL_FLX)
    .Field(dbeditPAIS_GRADE,[flRequired])
    .Field(dbeditRAZAO_SOCIAL,[flRequired])
    .Field(dbeditTELEFONE_1)
    .Field(dbeditTELEFONE_2)
    .Field(dbeditTELEFONE_3)
    .Field(dbeditTELEFONE_4)
    .Field(dbeditUSUARIO_ATUALIZACAO,[flReadOnly])
    .Field(dbeditUSUARIO_CADASTRO,[flReadOnly]);
end;

procedure TViewCadTabPessoa.FormResize(Sender: TObject);
begin
  inherited;
  panelCadLine01.Height := groupCadastro.Height;
end;

procedure TViewCadTabPessoa.OpenTable;
begin
  FPESSOA.Open;
  inherited;
end;

initialization
  RegisterClass(TViewCadTabPessoa);

finalization
  UnRegisterClass(TViewCadTabPessoa);

end.
