unit View.Cad.PessoaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, System.Actions,
  Vcl.ActnList, Vcl.Menus, Data.DB, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.DBCtrls, JvExMask, JvToolEdit,
  JvDBControls, Vcl.Mask, Vcl.Imaging.pngimage, Vcl.Grids, Vcl.DBGrids;

type
  TViewCadPessoaCliente = class(TViewBaseDBCad)
    cadCadastro: TTabSheet;
    panelDadosPrincipais: TPanel;
    groupDadosPrincipais: TGroupBox;
    labelNOME: TLabel;
    labelFANTASIA: TLabel;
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
    labelTelefone: TLabel;
    buttonConsultaCNPJ: TBitBtn;
    dbeditNOME: TDBEdit;
    dbeditCNPJ: TDBEdit;
    dbeditIE: TDBEdit;
    dbdateDATA_FUNDACAO: TJvDBDateEdit;
    dbcomboboxID_ENQUADRAMENTO: TDBComboBox;
    dbeditFANTASIA: TDBEdit;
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
    groupDadosComp: TGroupBox;
    labelTRANSPORTADORA: TLabel;
    labelCOND_PAGTO: TLabel;
    Label4: TLabel;
    labelCENTRO_CUSTO: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    dbcomboboxTIPO_FRETE: TDBComboBox;
    dbeditID_TRANSPORTADORA: TDBEdit;
    editTRANSPORTADORA: TEdit;
    dbeditID_COND_PAGTO: TDBEdit;
    editCOND_PAGTO: TEdit;
    editCENTRO_CUSTO: TEdit;
    dbeditID_CENTRO_CUSTO: TDBEdit;
    Edit1: TEdit;
    DBEdit1: TDBEdit;
    Edit2: TEdit;
    DBEdit2: TDBEdit;
    tabContatos: TTabSheet;
    panelContatos: TPanel;
    groupContatos: TGroupBox;
    DBGrid1: TDBGrid;
    labelCON_NOME: TLabel;
    labelCONT_EMAIL: TLabel;
    dbeditCONT_NOME: TDBEdit;
    dbeditCONT_EMAIL: TDBEdit;
    dbcheckboxCONT_RECEBE_NF: TDBCheckBox;
    dbcheckboxCONT_RECEBE_COBRANCA: TDBCheckBox;
    dbcheckboxCONT_RECEBE_OC: TDBCheckBox;
    tabEndereco: TTabSheet;
    panelCadDados2: TPanel;
    groupEnderecoEntrega: TGroupBox;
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
    groupEnderecoCobranca: TGroupBox;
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
  ViewCadPessoaCliente: TViewCadPessoaCliente;

implementation

uses
  Controller.Cad.Comum,
//  Controller.Cad.Pessoa,
//  Model.Entidade.Pessoa,
  Helper,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadCadPessoaCliente }

procedure TViewCadPessoaCliente.ConfigFields;
begin
  inherited;

end;

procedure TViewCadPessoaCliente.DoSetFocus;
begin
  inherited;

end;

procedure TViewCadPessoaCliente.OnFormCreate;
begin
  inherited;

end;

initialization
  RegisterClass(TViewCadPessoaCliente);

finalization
  UnRegisterClass(TViewCadPessoaCliente);

end.
