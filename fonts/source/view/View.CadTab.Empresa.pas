unit View.CadTab.Empresa;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Controller.Cad.Empresa,
  Data.DB,
  JvDBControls,
  JvExMask,
  JvToolEdit,
  System.Classes,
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
  Vcl.Menus,
  Vcl.StdCtrls,
  View.Base.DB.Cad, System.Actions, Vcl.ActnList, Vcl.CategoryButtons,
  Vcl.WinXPanels;

type
  TViewCadTabEmpresa = class(TViewBaseDBCad)
    tabCadastro: TTabSheet;
    groupDadosPrincipais: TGroupBox;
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
    labelEMAIL: TLabel;
    labelLOGOTIPO: TLabel;
    labelEMAIL_PED: TLabel;
    labelEMAIL_NFE: TLabel;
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
    dbimageLOGOTIPO: TDBImage;
    dbeditEMAIL_NFE: TDBEdit;
    dbeditEMAIL_PED: TDBEdit;
    buttonLOGOTIPOClear: TBitBtn;
    buttonLOOGOTIPOSelect: TBitBtn;
    dbeditTEL1_ROT: TDBEdit;
    dbeditTEL2_ROT: TDBEdit;
    dbeditTEL3_ROT: TDBEdit;
    tabOpcoes: TTabSheet;
    panelOpcoesA: TPanel;
    groupOpcoesOrcamento: TGroupBox;
    labelORCAMENTO_PASTA: TLabel;
    labelORCAMENTO_FORMATO_NOME: TLabel;
    labelORCAMENTO_OBSER: TLabel;
    dbeditORCAMENTO_PASTA: TDBEdit;
    dbmemoORCAMENTO_OBSER: TDBMemo;
    dbeditORCAMENTO_ARQ_PREFIX: TDBEdit;
    buttonOpenFolder: TBitBtn;
    groupMargens: TGroupBox;
    panelCTO_OPER: TPanel;
    labelCTO_OPER: TLabel;
    labelCTO_OPER_V: TLabel;
    dbeditCTO_OPER: TDBEdit;
    panelCTO_COM: TPanel;
    labelCTO_COM: TLabel;
    labelCTO_COM_P: TLabel;
    dbeditCTO_COM: TDBEdit;
    panelCTO_FRETE: TPanel;
    labelCTO_FRETE: TLabel;
    labelCTO_FRETE_P: TLabel;
    dbeditCTO_FRETE: TDBEdit;
    panelCTO_FIN: TPanel;
    labelCTO_FIN: TLabel;
    labelCTO_FIN_P: TLabel;
    dbeditCTO_FIN: TDBEdit;
    panelCTO_LUCRO: TPanel;
    labelCTO_LUCRO: TLabel;
    labelCTO_LUCRO_P: TLabel;
    dbeditCTO_LUCRO: TDBEdit;
    panelCTO_MAR_NEG: TPanel;
    labelCTO_MAR_NEG: TLabel;
    labelCTO_MAR_NEG_P: TLabel;
    dbeditCTO_MAR_NEG: TDBEdit;
    procedure buttonConsultaCNPJClick(Sender: TObject);
    procedure buttonLOGOTIPOClearClick(Sender: TObject);
    procedure buttonLOOGOTIPOSelectClick(Sender: TObject);
    procedure buttonOpenFolderClick(Sender: TObject);
    procedure dbeditID_EMPRESA_GRUPOEnter(Sender: TObject);
    procedure dbeditID_EMPRESA_GRUPOExit(Sender: TObject);
    procedure dbeditID_EMPRESA_GRUPOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbeditTEL1_NUMEnter(Sender: TObject);
    procedure dbeditTEL1_NUMExit(Sender: TObject);
  private
    { Private declarations }
    FControllerView: iControllerViewEmpresa;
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
  Controller.Cad.Comum,
  Model.Entidade.Empresa,
  System.MyUtils,
  System.StrUtils,
  Tools4D,
  Tools4D.Router,
  Tools4D.Types,
  View.Tool.EditCaption;

{$R *.dfm}

{ TViewCadTabEmpresa }

procedure TViewCadTabEmpresa.buttonConsultaCNPJClick(Sender: TObject);
begin
  TControllerCadComum.New.ConsultaCNPJ(FModelEntidade.DataSet,dbeditCNPJ.Field.AsString);
  //carregar valores
  try
    Screen.Cursor := crHourGlass;
    FControllerView.DoGetValue(dbeditID_CIDADE);
    FControllerView.DoGetValue(dbeditID_ESTADO);
    FControllerView.DoGetValue(dbeditID_PAIS);
    dbeditTEL1_NUMExit(dbeditTEL1_NUM);
    dbeditTEL1_NUMExit(dbeditTEL2_NUM);
    dbeditTEL1_NUMExit(dbeditTEL3_NUM);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TViewCadTabEmpresa.buttonLOGOTIPOClearClick(Sender: TObject);
begin
  if not Database.InEditModes(FModelEntidade.DataSet) then
    Exit;
  FModelEntidade.DataSet.FieldByName('LOGOTIPO').Clear;
end;

procedure TViewCadTabEmpresa.buttonLOOGOTIPOSelectClick(Sender: TObject);
begin
  if not Database.InEditModes(FModelEntidade.DataSet) then
    Exit;
  var LFileName: string := OpenDialog('Escolher imagem do logotipo').SelectPicture('bmp,jpg,jpeg');
  if LFileName <> '' then TBlobField(FModelEntidade.DataSet.FieldByName('LOGOTIPO')).LoadFromFile(LFileName);
end;

procedure TViewCadTabEmpresa.buttonOpenFolderClick(Sender: TObject);
begin
  if not Database.InEditModes(FModelEntidade.DataSet) then
    Exit;
  var LDirName: string := OpenDialog('Escolher local para salvar orçamentos').SelectPath;
  if LDirName <> '' then
    FModelEntidade.DataSet.FieldByName('ORCAMENTO_PASTA').AsString := LDirName;
end;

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
    .Field(dbeditID_ESTADO,[flRequired])
    .Field(dbeditID_PAIS,[flRequired])
    .Field(dbeditIE)
    .Field(dbeditLOGRADOURO)
    .Field(dbeditNOME,[flRequired])
    .Field(dbeditNUMERO)
    .Field(dbeditORCAMENTO_ARQ_PREFIX)
    .Field(dbeditORCAMENTO_PASTA)
    .Field(dbeditSIGLA)
    .Field(dbeditTEL1_NUM)
    .Field(dbeditTEL1_ROT)
    .Field(dbeditTEL2_NUM)
    .Field(dbeditTEL2_ROT)
    .Field(dbeditTEL3_NUM)
    .Field(dbeditTEL3_ROT)
    .Field(dbimageLOGOTIPO)
    .Field(dbmemoORCAMENTO_OBSER);
end;

procedure TViewCadTabEmpresa.dbeditID_EMPRESA_GRUPOEnter(Sender: TObject);
begin
  labelStbarCadastro.Caption := 'F9: Pesquisar | F11: Novo | F12: Alterar';
end;

procedure TViewCadTabEmpresa.dbeditID_EMPRESA_GRUPOExit(Sender: TObject);
begin
  FControllerView.DoGetValue(Sender);
end;

procedure TViewCadTabEmpresa.dbeditID_EMPRESA_GRUPOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  FControllerView.OnKeyDown(Sender,Key,Shift);
end;

procedure TViewCadTabEmpresa.dbeditTEL1_NUMEnter(Sender: TObject);
begin
  TDBEdit(Sender).Field.EditMask := '';
end;

procedure TViewCadTabEmpresa.dbeditTEL1_NUMExit(Sender: TObject);
begin
  FControllerView.TelefoneMaskEdit(Sender);
end;

procedure TViewCadTabEmpresa.DoSetFocus;
begin
  inherited;
  dbeditID_EMPRESA_GRUPO.SetFocus;
end;

procedure TViewCadTabEmpresa.OnFormCreate;
begin
  FModelEntidade := TModelEmpresa.New(FConnection);
  FControllerCad := TControllerCadEmpresa.New(FModelEntidade.DataSet);
  FControllerView := TControllerViewEmpresa.New(Self);
  inherited;
end;

procedure TViewCadTabEmpresa.pageCadastroDrawTab(Control: TCustomTabControl;
  TabIndex: Integer; const Rect: TRect; Active: Boolean);
begin
  inherited;
  Control.Brush.Color := clWindow;
end;

initialization
  RegisterClass(TViewCadTabEmpresa);

finalization
  UnRegisterClass(TViewCadTabEmpresa);

end.
