unit View.CadCad.Pessoa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, System.Actions,
  Vcl.ActnList, Vcl.Menus, Data.DB, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.DBCtrls, JvExMask, JvToolEdit,
  JvDBControls, Vcl.Mask, Vcl.Imaging.pngimage, Vcl.WinXPanels;

type
  TViewCadCadPessoa = class(TViewBaseDBCad)
    tabCadastro: TTabSheet;
    panelCadDados01: TPanel;
    panelCadDados02: TPanel;
    tabContatos: TTabSheet;
    panelCadDados03: TPanel;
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
    groupboxRelacionamento: TGroupBox;
    dbcheckboxEmpresaGrupo: TDBCheckBox;
    dbcheckboxCliente: TDBCheckBox;
    dbcheckboxFornecedor: TDBCheckBox;
    dbcheckboxTransportadora: TDBCheckBox;
    dbcheckboxRepresentante: TDBCheckBox;
    dbcheckboxColaborador: TDBCheckBox;
    labelTelefone: TLabel;
    cardCliente: TCardPanel;
    Card1: TCard;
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
