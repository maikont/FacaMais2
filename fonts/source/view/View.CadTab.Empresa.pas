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
  View.Base.DB.Cad;

type
  TViewCadTabEmpresa = class(TViewBaseDBCad)
    buttonConsultaCNPJ: TBitBtn;
    buttonLOGOTIPOClear: TBitBtn;
    buttonLOOGOTIPOSelect: TBitBtn;
    buttonOpenFolder: TBitBtn;
    dbcomboboxID_ENQUADRAMENTO: TDBComboBox;
    dbeditBAIRRO: TDBEdit;
    dbeditCEP: TDBEdit;
    dbeditCNPJ: TDBEdit;
    dbeditCOMPLEMENTO: TDBEdit;
    dbeditCTO_COM: TDBEdit;
    dbeditCTO_FIN: TDBEdit;
    dbeditCTO_FRETE: TDBEdit;
    dbeditCTO_LUCRO: TDBEdit;
    dbeditCTO_MAR_NEG: TDBEdit;
    dbeditCTO_OPER: TDBEdit;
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
    dbeditORCAMENTO_ARQ_PREFIX: TDBEdit;
    dbeditORCAMENTO_PASTA: TDBEdit;
    dbeditSIGLA: TDBEdit;
    dbeditTEL1_NUM: TDBEdit;
    dbeditTEL1_ROT: TDBEdit;
    dbeditTEL2_NUM: TDBEdit;
    dbeditTEL2_ROT: TDBEdit;
    dbeditTEL3_NUM: TDBEdit;
    dbeditTEL3_ROT: TDBEdit;
    dbimageLOGOTIPO: TDBImage;
    dbmemoORCAMENTO_OBSER: TDBMemo;
    editCIDADE: TEdit;
    editEMPRESA_GRUPO: TEdit;
    editESTADO: TEdit;
    editPAIS: TEdit;
    groupCadastro: TGroupBox;
    groupMargens: TGroupBox;
    groupOpcoesOrcamento: TGroupBox;
    labelBAIRRO: TLabel;
    labelCEP: TLabel;
    labelCNPJ: TLabel;
    labelCOMPLEMENTO: TLabel;
    labelCTO_COM: TLabel;
    labelCTO_FIN: TLabel;
    labelCTO_FRETE: TLabel;
    labelCTO_LUCRO: TLabel;
    labelCTO_MAR_NEG: TLabel;
    labelCTO_OPER: TLabel;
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
    tabComplemento: TTabSheet;
    tabOpções: TTabSheet;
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
  finally
    Screen.Cursor := crDefault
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
    FModelEntidade.DataSet.FieldByName('FORCAMENTO_PASTA').AsString := LDirName;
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
  WriteValueStatusBar(statusbarDB,'F9: Pesquisar | F11: Novo | F12: Alterar');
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
  TDBEdit(Sender).Field.EditMask := MaskEdit.Phone(TDBEdit(Sender).Field.AsString.Length);
end;

procedure TViewCadTabEmpresa.DoSetFocus;
begin
  inherited;
  pageEmpresa.ActivePageIndex := 0;
  dbeditID_EMPRESA_GRUPO.SetFocus;
end;

procedure TViewCadTabEmpresa.OnFormCreate;
begin
  FModelEntidade := TModelEmpresa.New(FConnection);
  FControllerCad := TControllerCadEmpresa.New(FModelEntidade.DataSet);
  FControllerView := TControllerViewEmpresa.New(Self);
  //esconde a tab Complemento enquanto não for implemetado
  //nenhum controle através dela.
  tabComplemento.TabVisible := False;

  inherited;
end;

initialization
  RegisterClass(TViewCadTabEmpresa);

finalization
  UnRegisterClass(TViewCadTabEmpresa);

end.
