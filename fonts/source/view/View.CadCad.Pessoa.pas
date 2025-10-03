unit View.CadCad.Pessoa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, System.Actions,
  Vcl.ActnList, Vcl.Menus, Data.DB, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.DBCtrls, JvExMask, JvToolEdit,
  JvDBControls, Vcl.Mask, Vcl.Imaging.pngimage;

type
  TViewCadCadPessoa = class(TViewBaseDBCad)
    tabCadastro: TTabSheet;
    panelCadDados01: TPanel;
    panelCadDados02: TPanel;
    TabSheet1: TTabSheet;
    panelCadDadosEnd: TPanel;
    groupDadosEntrega: TGroupBox;
    labelENT_ID_PESSOA: TLabel;
    labelENT_CIDADE: TLabel;
    labelENT_ENDERECO: TLabel;
    labelENT_NUMERO: TLabel;
    labelENT_BAIRRO: TLabel;
    labelENT_COMPLEMENTO: TLabel;
    labelENT_CEP: TLabel;
    dbeditENT_ID_PESSOA: TDBEdit;
    editENT_PESSOA: TEdit;
    dbeditENT_ID_CIDADE: TDBEdit;
    editENT_CIDADE: TEdit;
    checkboxENT_FAT_CONTA_ORDEM: TDBCheckBox;
    dbeditENT_ENDERECO: TDBEdit;
    dbeditENT_NUMERO: TDBEdit;
    dbeditENT_BAIRRO: TDBEdit;
    dbeditENT_COMPLEMENTO: TDBEdit;
    dbeditENT_CEP: TDBEdit;
    groupDadosCobranca: TGroupBox;
    Label8: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    DBEdit8: TDBEdit;
    Edit5: TEdit;
    DBEdit14: TDBEdit;
    Edit6: TEdit;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    panelCadDados03: TPanel;
    panelCadRelacionamento: TPanel;
    groupboxRelacionamento: TGroupBox;
    dbcheckboxEmpresaGrupo: TDBCheckBox;
    dbcheckboxCliente: TDBCheckBox;
    dbcheckboxFornecedor: TDBCheckBox;
    dbcheckboxTransportadora: TDBCheckBox;
    dbcheckboxRepresentante: TDBCheckBox;
    dbcheckboxColaborador: TDBCheckBox;
    panelDadosPrincipais: TPanel;
    groupDadosPrincipais: TGroupBox;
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
    labelEMAIL: TLabel;
    imageCNPJError: TImage;
    buttonConsultaCNPJ: TBitBtn;
    dbeditNOME: TDBEdit;
    dbeditCNPJ: TDBEdit;
    dbeditIE: TDBEdit;
    dbdateDATA_FUNDACAO: TJvDBDateEdit;
    dbcomboboxID_ENQUADRAMENTO: TDBComboBox;
    dbeditFANTASIA: TDBEdit;
    dbeditSIGLA: TDBEdit;
    dbeditLOGRADOURO: TDBEdit;
    dbeditNUMERO: TDBEdit;
    dbeditCOMPLEMENTO: TDBEdit;
    dbeditBAIRRO: TDBEdit;
    dbeditCEP: TDBEdit;
    dbeditID_CIDADE: TDBEdit;
    editCIDADE: TEdit;
    dbeditTEL1_NUM: TDBEdit;
    dbeditTEL2_NUM: TDBEdit;
    dbeditTEL3_NUM: TDBEdit;
    dbeditEMAIL: TDBEdit;
    dbeditTEL1_ROT: TDBEdit;
    dbeditTEL2_ROT: TDBEdit;
    dbeditTEL3_ROT: TDBEdit;
    groupDadosCobEnt: TGroupBox;
    labelTRANSPORTADORA: TLabel;
    labelCOND_PAGTO: TLabel;
    Label4: TLabel;
    dbcomboboxTIPO_FRETE: TDBComboBox;
    dbeditID_TRANSPORTADORA: TDBEdit;
    editTRANSPORTADORA: TEdit;
    dbeditID_COND_PAGTO: TDBEdit;
    editCOND_PAGTO: TEdit;
    editCENTRO_CUSTO: TEdit;
    labelCENTRO_CUSTO: TLabel;
    dbeditID_CENTRO_CUSTO: TDBEdit;
    Edit1: TEdit;
    DBEdit1: TDBEdit;
    Label1: TLabel;
    Edit2: TEdit;
    DBEdit2: TDBEdit;
    Label2: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ViewCadCadPessoa: TViewCadCadPessoa;

implementation

{$R *.dfm}

initialization
  RegisterClass(TViewCadCadPessoa);

finalization
  UnRegisterClass(TViewCadCadPessoa);

end.
