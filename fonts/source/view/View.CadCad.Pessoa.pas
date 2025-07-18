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
    panelCadastro1: TPanel;
    groupboxRelacionamento: TGroupBox;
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
