unit View.CadTab.Empresa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, Vcl.Menus, Data.DB,
  System.ImageList, Vcl.ImgList, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls,
  Vcl.DBCtrls, Vcl.Buttons, Vcl.ComCtrls, JvExMask, JvToolEdit, JvDBControls, Controller.Cad.Empresa;

type
  TViewCadTabEmpresa = class(TViewBaseDBCad)
    buttonConsultaCNPJ: TBitBtn;
    buttonLOGOTIPOClear: TBitBtn;
    buttonLOOGOTIPOSelect: TBitBtn;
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
    dbeditTEL1_ROT: TDBEdit;
    dbeditTEL2_ROT: TDBEdit;
    dbeditTEL3_ROT: TDBEdit;
    procedure dbeditTEL1_NUMEnter(Sender: TObject);
    procedure dbeditTEL1_NUMExit(Sender: TObject);
    procedure buttonOpenFolderClick(Sender: TObject);
    procedure buttonLOOGOTIPOSelectClick(Sender: TObject);
    procedure buttonLOGOTIPOClearClick(Sender: TObject);
    procedure dbeditTEL1_ROTDblClick(Sender: TObject);
    procedure buttonConsultaCNPJClick(Sender: TObject);
    procedure dbeditID_EMPRESA_GRUPOExit(Sender: TObject);
    procedure dbeditID_EMPRESA_GRUPOEnter(Sender: TObject);
    procedure dbeditID_EMPRESA_GRUPOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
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
  Tools4D,
  System.StrUtils,
  Controller.Cad.Comum,
  System.MyUtils,
  Model.Entidade.Empresa,
  Tools4D.Router,
  Tools4D.Types, View.Tool.EditCaption;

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
    .Field(dbeditTEL1_ROT)
    .Field(dbeditTEL2_ROT)
    .Field(dbeditTEL3_ROT);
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

procedure TViewCadTabEmpresa.dbeditTEL1_ROTDblClick(Sender: TObject);
begin
  inherited;
  //  altera o rótulo do telefone:
//  if Database.InEditModes(FModelEntidade.DataSet) then
//    with TDBEdit(Sender) do
//    begin
//      Field.AsString := TViewToolEditCaption.New(Self).ChangeCaption(Field.AsString);
//    end
//  else
//    MyMessage.Atencao(Self.Caption,'O formulário não está em modo de edição!');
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
  inherited;
end;

initialization
  RegisterClass(TViewCadTabEmpresa);

finalization
  UnRegisterClass(TViewCadTabEmpresa);

end.
