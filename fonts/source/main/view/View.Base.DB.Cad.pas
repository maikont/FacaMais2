unit View.Base.DB.Cad;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Data.DB,
  System.Classes,
  System.ImageList,
  System.StrUtils,
  System.SysUtils,
  System.Variants,
  Vcl.Buttons,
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
  View.Base.DB;

type
  TViewBaseDBCad = class(TViewBaseDB)
    buttonAlterar: TBitBtn;
    buttonAnterior: TBitBtn;
    buttonConsultar: TBitBtn;
    buttonDesfazer: TBitBtn;
    buttonExlcuir: TBitBtn;
    buttonGerarId: TBitBtn;
    buttonHelp: TSpeedButton;
    buttonIncluir: TBitBtn;
    buttonPesquisar: TBitBtn;
    buttonPrimeiro: TBitBtn;
    buttonProcurar: TBitBtn;
    buttonProximo: TBitBtn;
    buttonRecursos: TBitBtn;
    buttonSalvar: TBitBtn;
    buttonUltimo: TBitBtn;
    dbeditCadNome: TDBEdit;
    editCadCodigo: TEdit;
    labelAcao: TLabel;
    labelCadCodigo: TLabel;
    labelCadNome: TLabel;
    menuRecCopiar: TMenuItem;
    menuRecursos: TPopupMenu;
    panelControleFundo: TPanel;
    panelCtrl: TPanel;
    panelCtrlNavegatorLN: TPanel;
    panelCtrlNavgator: TPanel;
    panelLine01: TPanel;
    panelLine02: TPanel;
    panelTb: TPanel;
    panelTbHelp: TPanel;
    panelToolBarFundo: TPanel;
    procedure buttonAnteriorClick(Sender: TObject);
    procedure buttonIncluirClick(Sender: TObject);
    procedure buttonPesquisarClick(Sender: TObject);
    procedure buttonRecursosClick(Sender: TObject);
    procedure editCadCodigoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    function CanStateChange(AActName: string): Boolean;
    function OnBeforeAction(AValue:string=''): Boolean;
    function OnBeforeActionAlterar(AValue:string=''): Boolean;
    function OnBeforeActionIncluir(AValue:string=''): Boolean;
    procedure ConfigBtnVisible;
    procedure ConfigEditCad(const ASetFocusCodigo:Boolean=True);
    procedure DoAction;
    procedure DoTableCancel;
    procedure DoTableOpen(const AValue:string='');
    procedure OnButtonClick(ASender:TComponent);
    procedure OnButtonClickAlterar;
    procedure OnButtonClickBuscar;
    procedure OnButtonClickDesfazer;
    procedure OnButtonClickExcluir;
    procedure OnButtonClickIncluir;
    procedure OnButtonClickProcurar;
    procedure OnButtonClickSalvar;
  public
    { Public declarations }
  protected
    { Protected declarations }
    FPopupRecursoVisible: Boolean;
    FTableOpened: Boolean;
  protected
    { Protected declarations }
    { inherited from <View.Base.DB> (override) }
//    procedure ConfigEntidade; override;
//    procedure ConfigEvents; override;
//    procedure ConfigFields; override;
//    procedure ConfigLoadData; override;
//    procedure Connect; override;
    procedure OnFormCreate; override;
//    procedure OnFormShow; override;
  protected
    { Protected declarations }
    { inherited from <View.Base.DB.Cad> (override) }
    function ApplyUpdates: Boolean; virtual;
    function CanSave: Boolean; virtual;
    procedure CloseTable; virtual;
    procedure DoActAlterar; virtual;
    procedure DoActBuscar; virtual;
    procedure DoActCopiar; virtual;
    procedure DoActDesfazer; virtual;
    procedure DoActExcluir; virtual;
    procedure DoActIncluir; virtual;
    procedure DoActProcurar; virtual;
    procedure DoActSalvar; virtual;
    procedure OpenTable(const AValue:string); virtual;
    procedure ScrollTable(AActionScroll: string); virtual;
  end;

var
  ViewBaseDBCad: TViewBaseDBCad;

implementation

uses
  Tools4D,
  Tools4D.Router,
  Tools4D.Types,
  Model.Connection,
  System.MyUtils;

{$R *.dfm}

function TViewBaseDBCad.OnBeforeAction(AValue:string=''): Boolean;
begin
  Result := False;
  FMainTable.DisableControls;
  case FActionState of
    asBrowse: ;
    asConsulting: ;
    asCopy: ;
    asDelete: ;
    asEdit: Result := OnBeforeActionAlterar(AValue);
    asInsert: Result := OnBeforeActionIncluir(AValue);
    asSave: ;
  else
    Result := True;
  end;
  FMainTable.EnableControls;
end;

function TViewBaseDBCad.OnBeforeActionAlterar(AValue: string): Boolean;
begin
  Result := False;
  OpenTable(AValue);
  Result := FMainTable.RecordCount > 0;
  if not Result then
  begin
    CloseTable;
    MyMessage.Show('Alterar',mtAtencao,
      Concat('Não existe nenhum registro com este código nesta tabela!',sLineBreak,
      'Defina outro código e tente novamenete.',sDblLineBreack,
      'Se o problema persistir, contate o responsável pelo sistema!'));
    editCadCodigo.SetFocus;
  end;
end;

function TViewBaseDBCad.OnBeforeActionIncluir(AValue:string=''): Boolean;
begin
  Result := False;
  OpenTable(AValue);
  Result := FMainTable.RecordCount = 0;
  if not Result then
  begin
    CloseTable;
    MyMessage.Show('Incluir',mtAtencao,
      Concat('Já existe um cadastro com este código!',sLineBreak,
      'Defina outro código e tente novamenete.',sDblLineBreack,
      'Se o problema persistir, contate o responsável pelo sistema!'));
    editCadCodigo.SetFocus;
  end;
end;

procedure TViewBaseDBCad.OnButtonClick(ASender:TComponent);
begin
  ///  Se o formulario estiver em modo de edicao, questiona o usuario
  ///  se ele realmente deseja alterar o estado do formulario.
  if not CanStateChange(Copy(ASender.Name,7,Length(ASender.Name))) then
    Exit;
  ///  Captura o caption do botao que invocou o metodo, e prepara o formulario
  ///  para a acao especifica.
  FActionState := GetActionState(Copy(ASender.Name,7,Length(ASender.Name)));
  ConfigBtnVisible;
  case FActionState of
    asBrowse:     OnButtonClickProcurar;
    asCancel:     OnButtonClickDesfazer;
    asConsulting: OnButtonClickBuscar;
    asDelete:     OnButtonClickExcluir;
    asEdit:       OnButtonClickAlterar;
    asInsert:     OnButtonClickIncluir;
    asNull:       OnButtonClickDesfazer;
    asSave:       OnButtonClickSalvar;
  end;
end;

procedure TViewBaseDBCad.OnButtonClickAlterar;
begin
  buttonSalvar.Left := 141;
  buttonDesfazer.Left := 271;
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickBuscar;
begin
  buttonDesfazer.Left := 455;
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickDesfazer;
begin
  editCadCodigo.ReadOnly := True;
  editCadCodigo.Clear;
end;

procedure TViewBaseDBCad.OnButtonClickExcluir;
begin
  buttonDesfazer.Left := 271;
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickIncluir;
begin
  buttonSalvar.Left := 141;
  buttonDesfazer.Left := 271;
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickProcurar;
begin
  DoActProcurar;
end;

procedure TViewBaseDBCad.OnButtonClickSalvar;
begin

end;

procedure TViewBaseDBCad.DoActAlterar;
begin
  labelAcao.Caption := 'Alterar';
  editCadCodigo.ReadOnly := True;
  { No formulario herdado:                                }
  { Preparar a formulario para inclusao de novo cadastro  }
  { FTABLEA.Edit;                                         }
end;

procedure TViewBaseDBCad.DoActBuscar;
begin
  labelAcao.Caption := 'Buscar';
//  DoTableOpen(editCadCodigo.Text);
end;

procedure TViewBaseDBCad.DoActCopiar;
begin
  { No formulario herdado:                                }
  { Implementar o metodo de copia de cadastro             }

  { Implementar formulario para copias multiplas em       }
  { para situacoes especificas (ex: produtos              }
end;

procedure TViewBaseDBCad.DoActDesfazer;
begin
  labelAcao.Caption := '';


  { No formulario herdado:                                }
  { Chamar o metodo cancelar na tabela                    }
end;

procedure TViewBaseDBCad.DoActExcluir;
begin
  if not MyMessage.WinDialog('Excluir','Confirma exclusão do cadastro?') then
    Exit;
  { Chamar o metodo que exclui o registro da tabela }
  { FTABLEA.Delete;                                 }
end;

procedure TViewBaseDBCad.DoActIncluir;
begin
  labelAcao.Caption := 'Incluir';
  editCadCodigo.ReadOnly := True;
  { No formulario herdado:                                }
  { Preparar a formulario para inclusao de novo cadastro  }
  { FTABLEA.Append;                                       }
end;

procedure TViewBaseDBCad.DoAction;
begin
  if not OnBeforeAction(editCadCodigo.Text) then
  begin
    Exit;
    DoActDesfazer;
    CloseTable;
  end
  else
  begin
    case FActionState of
      asBrowse:     DoActProcurar;
      asCancel:     DoActDesfazer;
      asConsulting: DoActBuscar;
      asCopy:       DoActCopiar;
      asDelete:     DoActExcluir;
      asEdit:       DoActAlterar;
      asInsert:     DoActIncluir;
      asNull:       DoActDesfazer;
      asSave:       DoActSalvar;
    end;
  end;
end;

procedure TViewBaseDBCad.DoActProcurar;
begin
//todo: Implementar tela de pesquisa de cadastro.
end;

procedure TViewBaseDBCad.DoActSalvar;
var
  LFocusedControl: TWinControl;
begin
  { altera o cursor, captura o componente em foco e altera o componente em foco:        }
  { Quando o usuario altera algum dado em um componente DB e o foco nao e alterado      }
  { o componente dataset não altera os dados daquele campo.                             }
  { Por isso foi implementada a linha para alterar o foco do cursor para outro          }
  { componente padrao do formulario.                                                    }
  LFocusedControl := GetFocusedControl(Self);
  try
    Screen.Cursor := crHourGlass;
    panelCtrl.SetFocus;
    FMainTable.DisableControls;
    if CanSave then
    begin
      ReplaceCharacters(FMainTable);
      ApplyUpdates;
      FOrmConnection.Commit;
      DataBase.RefreshConnection(modelConnection.FConnMain);
      //apos o salvamento do cadastro alterar o estado do formulario para consultando
      OnButtonClick(buttonConsultar);
    end;
  finally
    if Assigned(LFocusedControl) then
      LFocusedControl.SetFocus;
    FMainTable.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TViewBaseDBCad.DoTableCancel;
begin
  DoActDesfazer;
end;

procedure TViewBaseDBCad.DoTableOpen(const AValue:string='');
begin
  if AValue = '' then
    Exit;
  FMainTable.DisableControls;
  if OnBeforeAction(AValue) then
    DoAction
  else
    DoActDesfazer;
  FMainTable.EnableControls;
end;

function TViewBaseDBCad.ApplyUpdates: Boolean;
begin
  Result := False;
end;

procedure TViewBaseDBCad.buttonAnteriorClick(Sender: TObject);
begin
  ScrollTable(StringReplace(TComponent(Sender).Name,'button','',[rfReplaceAll]));
end;

procedure TViewBaseDBCad.buttonIncluirClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  OnButtonClick(TComponent(Sender));
  Screen.Cursor := crDefault;
end;

procedure TViewBaseDBCad.buttonPesquisarClick(Sender: TObject);
begin
  DoAction;
end;

procedure TViewBaseDBCad.buttonRecursosClick(Sender: TObject);
begin
  inherited;
  if FPopupRecursoVisible then
  begin
    Component.PopupMenu(menuRecursos).Close;
    FPopupRecursoVisible := False;
  end
  else
  begin
    Component.PopupMenu(menuRecursos).Open(buttonRecursos,ppTopLeft);
    FPopupRecursoVisible := True;
  end;
end;

function TViewBaseDBCad.CanStateChange(AActName: string): Boolean;
begin
  Result := not (FActionState in asEditModes);
  if not Result then
    Result := MyMessage.WinDialog(AActName,dtYesNo,
      Concat('As informações que não foram salvas serão perdidas.',sDblLineBreack,'Deseja continuar?'));
end;

procedure TViewBaseDBCad.ConfigEditCad(const ASetFocusCodigo:Boolean=True);
begin
  if (FActionState = asConsulting) then
  begin
    editCadCodigo.ReadOnly := False;
    editCadCodigo.SetFocus;
  end
  else
    editCadCodigo.ReadOnly := True;

  if FActionState = asCancel then
  begin
    editCadCodigo.Clear;
  end;
end;

procedure TViewBaseDBCad.ConfigBtnVisible;
begin
  buttonAlterar.Visible   := FActionState in BtnAlterarVisible;
  buttonConsultar.Visible := FActionState in BtnBuscarVisible;
  buttonDesfazer.Visible  := FActionState in BtnDesfazerVisible;
  buttonExlcuir.Visible   := FActionState in BtnExcluirVisible;
  buttonRecursos.Visible  := FActionState in BtnRecursosVisible;
  buttonIncluir.Visible   := FActionState in BtnIncluirVisible;
  buttonProcurar.Visible  := FActionState in BtnProcurarVisible;
  buttonSalvar.Visible    := FActionState in BtnSalvarVisible;
end;

procedure TViewBaseDBCad.editCadCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN: buttonPesquisar.SetFocus;
  end;
end;

procedure TViewBaseDBCad.FormShow(Sender: TObject);
begin
  inherited;
  FPopupRecursoVisible := False;
  OnButtonClick(buttonDesfazer);
end;

procedure TViewBaseDBCad.OnFormCreate;
begin
  inherited;
  FActionState := asNull;
end;

procedure TViewBaseDBCad.OpenTable(const AValue:string);
begin
  { Chamar o metodo que abre a tabela no formulario herdado }
  { FTABLEA.Open(AValue);                                   }
end;

procedure TViewBaseDBCad.ScrollTable(AActionScroll: string);
begin
  Screen.Cursor := crHourGlass;
  FMainTable.DisableControls;
  try
    if FActionState = asNull      then
      DoTableOpen;
    if FMainTable.RecordCount = 0  then
      Exit;
    case IndexStr(AActionScroll.ToLower,['anterior','proximo','primeiro','ultimo']) of
      0: begin
           if FMainTable.RecNo = 1 then
             FMainTable.Last
           else
             FMainTable.Prior;
         end;
      1: begin
           if FMainTable.RecNo = FMainTable.RecordCount then
             FMainTable.First
           else
             FMainTable.Next;
         end;
      2: FMainTable.First;
      3: FMainTable.Last;
    end;
  finally
    FMainTable.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TViewBaseDBCad.CloseTable;
begin

end;

function TViewBaseDBCad.CanSave: Boolean;
begin
  Result := False;
  { Chamar o metodo que verifica possiveis erros de inclusao/salvamento }
end;

//initialization
//  RegisterClass(TViewBaseDBCad);
//
//finalization
//  UnRegisterClass(TViewBaseDBCad);

end.
