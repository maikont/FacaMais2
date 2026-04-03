unit View.CadEmpresa;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Data.DB,
  JvDBControls,
  JvExMask,
  JvToolEdit,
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
  Vcl.Imaging.pngimage,
  Vcl.ImgList,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,
  View.Base.DB.Cad, Vcl.WinXPanels, Vcl.CategoryButtons;

type
  TViewCadEmpresa = class(TViewBaseDBCad)
    buttonOpenFolder: TBitBtn;
    dbeditCTO_COM: TDBEdit;
    dbeditCTO_FIN: TDBEdit;
    dbeditCTO_FRETE: TDBEdit;
    dbeditCTO_LUCRO: TDBEdit;
    dbeditCTO_MAR_NEG: TDBEdit;
    dbeditCTO_OPER: TDBEdit;
    dbeditORCAMENTO_ARQ_PREFIX: TDBEdit;
    dbeditORCAMENTO_PASTA: TDBEdit;
    dbmemoORCAMENTO_OBSER: TDBMemo;
    groupMargens: TGroupBox;
    groupOpcoesOrcamento: TGroupBox;
    labelCTO_COM: TLabel;
    labelCTO_COM_P: TLabel;
    labelCTO_FIN: TLabel;
    labelCTO_FIN_P: TLabel;
    labelCTO_FRETE: TLabel;
    labelCTO_FRETE_P: TLabel;
    labelCTO_LUCRO: TLabel;
    labelCTO_LUCRO_P: TLabel;
    labelCTO_MAR_NEG: TLabel;
    labelCTO_MAR_NEG_P: TLabel;
    labelCTO_OPER: TLabel;
    labelCTO_OPER_V: TLabel;
    labelORCAMENTO_FORMATO_NOME: TLabel;
    labelORCAMENTO_OBSER: TLabel;
    labelORCAMENTO_PASTA: TLabel;
    panelCTO_COM: TPanel;
    panelCTO_FIN: TPanel;
    panelCTO_FRETE: TPanel;
    panelCTO_LUCRO: TPanel;
    panelCTO_MAR_NEG: TPanel;
    panelCTO_OPER: TPanel;
    panelOpcoesA: TPanel;
    tabCadastro: TTabSheet;
    tabOpcoes: TTabSheet;
    actCustos: TAction;
    cardCustos: TCard;
    groupCusto: TGroupBox;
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
    labelEMAIL: TLabel;
    labelLOGOTIPO: TLabel;
    labelEMAIL_PED: TLabel;
    labelEMAIL_NFE: TLabel;
    imageCNPJError: TImage;
    buttonConsultaCNPJ: TBitBtn;
    dbeditNOME: TDBEdit;
    dbeditID_EMPRESA_GRUPO: TDBEdit;
    editEMPRESA_GRUPO: TEdit;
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
    dbimageLOGOTIPO: TDBImage;
    dbeditEMAIL_NFE: TDBEdit;
    dbeditEMAIL_PED: TDBEdit;
    buttonLOGOTIPOClear: TBitBtn;
    buttonLOOGOTIPOSelect: TBitBtn;
    labelTelefone: TLabel;
    procedure buttonConsultaCNPJClick(Sender: TObject);
    procedure buttonLOGOTIPOClearClick(Sender: TObject);
    procedure buttonLOOGOTIPOSelectClick(Sender: TObject);
    procedure buttonOpenFolderClick(Sender: TObject);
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
  ViewCadEmpresa: TViewCadEmpresa;

implementation

uses
  Controller.Cad.Comum,
  Controller.CadEmpresa,
  Model.Entidade.CadEmpresa,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabEmpresa }

procedure TViewCadEmpresa.buttonConsultaCNPJClick(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;
    TControllerCadComum.New.ConsultaCNPJ(FModelEntidade.DataSet,dbeditCNPJ.Field.AsString);
    FControllerCadComum.DoGetValue(dbeditID_CIDADE,editCIDADE);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TViewCadEmpresa.buttonLOGOTIPOClearClick(Sender: TObject);
begin
  if not UNodusDB.Manager.DataSet(FModelEntidade.DataSet).InEditModes then
    Exit;
  FModelEntidade.DataSet.FieldByName('LOGOTIPO').Clear;
end;

procedure TViewCadEmpresa.buttonLOOGOTIPOSelectClick(Sender: TObject);
var
  LFileName: string;
begin
  if not UNodusDB.Manager.DataSet(FModelEntidade.DataSet).InEditModes then
    Exit;
  LFileName := UOpenDialog('Escolher imagem do logotipo').SelectPicture('bmp,jpg,jpeg');
  if LFileName <> '' then TBlobField(FModelEntidade.DataSet.FieldByName('LOGOTIPO')).LoadFromFile(LFileName);
end;

procedure TViewCadEmpresa.buttonOpenFolderClick(Sender: TObject);
var
  LDirName: string;
begin
  if not UNodusDB.Manager.DataSet(FModelEntidade.DataSet).InEditModes then
    Exit;
  LDirName := UOpenDialog('Escolher local para salvar orçamentos').SelectPath;
  if LDirName <> '' then
    FModelEntidade.DataSet.FieldByName('ORCAMENTO_PASTA').AsString := LDirName;
end;

procedure TViewCadEmpresa.ConfigFields;
begin
  inherited;
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbcomboboxID_ENQUADRAMENTO,[flRequired])
    .Field(dbeditBAIRRO)
    .Field(dbeditCEP)
    .Field(dbeditCNPJ,[flRequired])
    .Field(dbeditCOMPLEMENTO)
    .Field(dbeditCTO_COM)
    .Field(dbeditCTO_FIN)
    .Field(dbeditCTO_FRETE)
    .Field(dbeditCTO_LUCRO)
    .Field(dbeditCTO_MAR_NEG)
    .Field(dbeditCTO_OPER)
    .Field(dbdateDATA_FUNDACAO)
    .Field(dbeditEMAIL)
    .Field(dbeditEMAIL_NFE)
    .Field(dbeditEMAIL_PED)
    .Field(dbeditFANTASIA)
    .Field(dbeditID_CIDADE,[flRequired])
    .Field(dbeditID_EMPRESA_GRUPO,[flRequired])
    .Field(dbeditIE)
    .Field(dbeditLOGRADOURO)
    .Field(dbeditNOME,[flRequired])
    .Field(dbeditNUMERO)
    .Field(dbeditORCAMENTO_ARQ_PREFIX)
    .Field(dbeditORCAMENTO_PASTA)
    .Field(dbeditSIGLA)
    .Field(dbeditTEL1_NUM)
    .Field(dbeditTEL2_NUM)
    .Field(dbeditTEL3_NUM)
    .Field(dbimageLOGOTIPO)
    .Field(dbmemoORCAMENTO_OBSER);
end;

procedure TViewCadEmpresa.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditID_EMPRESA_GRUPO);
end;

procedure TViewCadEmpresa.OnFormCreate;
begin
  FModelEntidade := TModelCadEmpresa.New(FConnection);
  FControllerCad := TControllerCadEmpresa.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadEmpresa);

finalization
  UnRegisterClass(TViewCadEmpresa);

end.
