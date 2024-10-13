unit View.Base.DB.Cad;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Controller.Interfaces,
  Data.DB,
  Model.Entidade.Interfaces,
  System.Classes,
  System.ImageList,
  System.StrUtils,
  System.SysUtils,
  System.Variants,
  Tools4D.Types,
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
  View.Base.DB, Vcl.CategoryButtons, System.Actions, Vcl.ActnList,
  Vcl.WinXPanels;

type
  TViewBaseDBCad = class(TViewBaseDB)
    buttonAnterior: TBitBtn;
    buttonBrowse: TBitBtn;
    buttonCancel: TBitBtn;
    buttonConsult: TBitBtn;
    buttonDelete: TBitBtn;
    buttonEdit: TBitBtn;
    buttonGerarId: TBitBtn;
    buttonHelp: TSpeedButton;
    buttonInsert: TBitBtn;
    buttonOpen: TBitBtn;
    buttonPrimeiro: TBitBtn;
    buttonProximo: TBitBtn;
    buttonRecursos: TBitBtn;
    buttonSave: TBitBtn;
    buttonUltimo: TBitBtn;
    dbcheckboxINATIVO: TDBCheckBox;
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
    panelLine02: TPanel;
    panelTb: TPanel;
    panelTbHelp: TPanel;
    panelToolBarFundo: TPanel;
    panelLegenda: TPanel;
    actionCadastro: TActionList;
    catCadastro: TCategoryButtons;
    cardpanelCadastro: TCardPanel;
    cardCadastro: TCard;
    groupCadastro: TGroupBox;
    procedure buttonAnteriorClick(Sender: TObject);
    procedure buttonInsertClick(Sender: TObject);
    procedure buttonOpenClick(Sender: TObject);
    procedure buttonRecursosClick(Sender: TObject);
    procedure editCadCodigoExit(Sender: TObject);
    procedure editCadCodigoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure catCadastroButtonClicked(Sender: TObject;
      const Button: TButtonItem);
  private
    { Private declarations }
    function CanStateChange(AActName: string): Boolean;
    procedure ConfigBtnLeft;
    procedure ConfigBtnVisible;
    procedure ConfigBtnVisibleBeforeAction;
    procedure ConfigEditCad(const ASetFocusCodigo:Boolean=True);
    //DoActions
    function DoAction: Boolean;
    function DoActionBrowse: Boolean;
    function DoActionCancel: Boolean;
    function DoActionClose: Boolean;
    function DoActionCopy: Boolean;
    function DoActionDelete: Boolean;
    function DoActionEdit: Boolean;
    function DoActionInsert: Boolean;
    function DoActionOpen: Boolean;
    function DoActionSave: Boolean;
    //OnButtonClick
    procedure OnButtonClick(ASender:TComponent);
    procedure OnButtonClickBrowse;
    procedure OnButtonClickCancel;
    procedure OnButtonClickConsult;
    procedure OnButtonClickDelete;
    procedure OnButtonClickEdit;
    procedure OnButtonClickInsert;
    procedure OnButtonClickSave(AInActionState: TActionState);
    //
    procedure EnableComponents(AEnable: Boolean);
    procedure ScrollTable(AActionScroll: string);
  public
    { Public declarations }
    FControllerCad: iControllerCad;
    FControllerEntidade: iControllerEntidade;
    FModelEntidade: iModelEntidade;
  protected
    { Protected declarations }
    FPopupRecursoVisible: Boolean;
    FPopupRecursoDoOpen: Boolean;
    // <View.Base.DB.Cad> inheritance methods (usar override)
    procedure OnButtonClickCopy; virtual;
    // <View.Base.DB> inherited methods (usar override)
    procedure ConfigDefaultValues; override;
    procedure ConfigEvents; override;
    procedure DoSetFocus; override;
    procedure OnFormCreate; override;
//    procedure ConfigFields; override;
//    procedure ConfigLoadValues; override;
//    procedure OnFormShow; override;
  end;

var
  ViewBaseDBCad: TViewBaseDBCad;

implementation

uses
  Controller.Entidade,
  Model.Connection,
  System.Math,
  System.MyUtils,
  Tools4D,
  Tools4D.Router;

{$R *.dfm}

{$REGION 'OnButtonClick'}
procedure TViewBaseDBCad.OnButtonClick(ASender:TComponent);
begin
  if not CanStateChange(Copy(ASender.Name,7,Length(ASender.Name))) then
    Exit;

  var LActionState := FActionState;
  FActionState := GetActionState(Copy(ASender.Name,7,Length(ASender.Name)));
  case FActionState of
    asBrowse:   OnButtonClickBrowse;
    asCancel:
    begin
      OnButtonClickCancel;
      DoActionCancel;
    end;
    asConsult:  OnButtonClickConsult;
    asDelete:   OnButtonClickDelete;
    asEdit:     OnButtonClickEdit;
    asInsert:   OnButtonClickInsert;
    asNull:     OnButtonClickCancel;
    asSave:     OnButtonClickSave(LActionState);
  end;
  ConfigBtnVisible;
end;

procedure TViewBaseDBCad.OnButtonClickBrowse;
begin
  //Implementar tela de consulta;
//  Search(modelConnection.FConnQuery,nil,editCadCodigo)
end;

procedure TViewBaseDBCad.OnButtonClickCancel;
begin
  labelAcao.Caption := '';
  panelLegenda.Color := clWhite;
  EnableComponents(False);
  editCadCodigo.ReadOnly := True;
  editCadCodigo.Clear;
end;

procedure TViewBaseDBCad.OnButtonClickConsult;
begin
  labelAcao.Caption := 'Consultar';
  panelLegenda.Color := clWhite;
  EnableComponents(False);
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickCopy;
begin
  //implementar método de cópia de cadastro;
end;

procedure TViewBaseDBCad.OnButtonClickDelete;
begin
  labelAcao.Caption := 'Excluir';
  panelLegenda.Color := $00B0B0FF;
  EnableComponents(False);
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickEdit;
begin
  labelAcao.Caption := 'Alterar';
  EnableComponents(True);
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickInsert;
begin
  labelAcao.Caption := 'Incluir';
  EnableComponents(True);
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickSave(AInActionState: TActionState);
begin
  FActionState := AInActionState;
  DoActionSave;
end;

procedure TViewBaseDBCad.buttonAnteriorClick(Sender: TObject);
begin
  ScrollTable(StringReplace(TComponent(Sender).Name,'button','',[rfReplaceAll]));
end;

procedure TViewBaseDBCad.buttonInsertClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  OnButtonClick(TComponent(Sender));
  Screen.Cursor := crDefault;
end;

procedure TViewBaseDBCad.buttonOpenClick(Sender: TObject);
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
{$ENDREGION}

{$REGION 'DoAction'}
function TViewBaseDBCad.DoAction: Boolean;
begin
  Result := False;
  case FActionState of
    asBrowse:   Result := DoActionBrowse;
    asCancel:   Result := DoActionCancel;
    asClose:    Result := DoActionClose;
    asConsult:  Result := DoActionOpen;
    asCopy:     Result := DoActionCopy;
    asDelete:   Result := DoActionDelete;
    asEdit:     Result := DoActionEdit;
    asInsert:   Result := DoActionInsert;
    asNull:     Result := DoActionCancel;
    asSave:     Result := DoActionSave;
  end;
end;

function TViewBaseDBCad.DoActionBrowse: Boolean;
begin
//todo: Implementar tela de pesquisa de cadastro.
  Result := False;
end;

function TViewBaseDBCad.DoActionCancel: Boolean;
begin
  FControllerEntidade.Cancel;
  FControllerEntidade.Close;
  for var i := 0 to Pred(Self.ComponentCount) do
  begin
    if Self.Components[i].ClassType = TEdit then
      TEdit(Self.Components[i]).Clear;
  end;
end;

function TViewBaseDBCad.DoActionClose: Boolean;
begin
  FControllerEntidade.Close;
end;

function TViewBaseDBCad.DoActionOpen: Boolean;
begin
  if not FControllerEntidade.Open(editCadCodigo.Text) then
  begin
    MyMessage.Error('Pesquisar',Concat('Não existe nenhum registro com este código.',sLineBreak,
      'Defina outro código e tente novamente.'));
    OnButtonClick(buttonCancel);
  end
  else
  begin
    FControllerCad.LoadValues(Self);
    buttonInsert.Visible    := (FActionState = asConsult);
    buttonEdit.Visible      := (FActionState = asConsult);
    buttonDelete.Visible    := (FActionState = asConsult);
    buttonRecursos.Visible  := (FActionState = asConsult) and (FPopupRecursoDoOpen);
    buttonCancel.Visible    := (FActionState = asConsult);
    ConfigBtnLeft;
  end;
end;

function TViewBaseDBCad.DoActionCopy: Boolean;
begin
  // Implementar no formulário herdado;
end;

function TViewBaseDBCad.DoActionDelete: Boolean;
begin
  editCadCodigo.ReadOnly := True;
  if FControllerEntidade.Open(editCadCodigo.Text) then
  begin
    if FControllerEntidade.Delete then
    begin
      editCadCodigo.Clear;
      FControllerEntidade.Close;
      MyMessage.Atencao('Excluir',Concat('O registro foi excluído!'));
    end;
  end
  else
  begin
    MyMessage.Atencao('Excluir',Concat('O código informado não está cadastrado!',sLineBreak,
      'Defina outro código e tente novamente.'));
    FControllerEntidade.Close;
    editCadCodigo.Clear;
    editCadCodigo.ReadOnly := False;
    editCadCodigo.SetFocus;
  end;
end;

function TViewBaseDBCad.DoActionEdit: Boolean;
begin
  editCadCodigo.ReadOnly := True;
  if FControllerEntidade.Open(editCadCodigo.Text) then
  begin
    FControllerEntidade.Edit;
    FControllerCad.LoadValues(Self);
    panelLegenda.Color := $00B0FFB0;
    buttonSave.Visible := True;
    ConfigBtnLeft;
    DoSetFocus;
  end
  else
  begin
    MyMessage.Atencao('Alterar',Concat('O código informado não está cadastrado!',sLineBreak,
      'Defina outro código e tente novamente.'));
    FControllerEntidade.Close;
    editCadCodigo.Clear;
    editCadCodigo.ReadOnly := False;
    editCadCodigo.SetFocus;
  end;
end;

function TViewBaseDBCad.DoActionInsert: Boolean;
begin
  editCadCodigo.ReadOnly := True;
  if not FControllerEntidade.Open(editCadCodigo.Text) then
  begin
    FControllerEntidade.Close;
    FControllerEntidade.Append;
    panelLegenda.Color := $00FFC082;
    buttonSave.Visible := True;
    ConfigBtnLeft;
    ConfigDefaultValues;
    DoSetFocus;
  end
  else
  begin
    MyMessage.Atencao('Incluir',Concat('O código informado já está cadastrado!',sLineBreak,
      'Defina outro código e tente novamente.'));
    FControllerEntidade.Close;
    editCadCodigo.Clear;
    editCadCodigo.ReadOnly := False;
    editCadCodigo.SetFocus;
  end;
end;

function TViewBaseDBCad.DoActionSave: Boolean;
var
  LFocusedControl: TWinControl;
begin
  LFocusedControl := GetFocusedControl(Self);
  try
    Screen.Cursor := crHourGlass;
    panelCtrl.SetFocus;
    if FControllerEntidade.ApplyUpdates(editCadCodigo.Text,FActionState) then
      OnButtonClick(buttonConsult);
  finally
    if Assigned(LFocusedControl) then
      if LFocusedControl.Parent.Enabled = True then
        LFocusedControl.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TViewBaseDBCad.DoSetFocus;
begin
  inherited;
  pageCadastro.ActivePageIndex := 0;
end;

{$ENDREGION}

function TViewBaseDBCad.CanStateChange(AActName: string): Boolean;
begin
  Result := True;
  if (AActName.ToLower = 'save') then
    Exit;
  if Database.InEditModes(FModelEntidade.DataSet) then
  begin
    Result := MyMessage.Dialog(AActName,Concat('As informações que não foram salvas serão perdidas.',
      sDblLineBreak,'Deseja continuar?'),dfNo,mdYesNo);
  end;
end;

procedure TViewBaseDBCad.catCadastroButtonClicked(Sender: TObject;
  const Button: TButtonItem);
begin
  var LCardName: string := MappingName(TCategoryButtons(Sender).Name);
  var LCardPanel: TCardPanel := TCardPanel(FindComponent(Concat('cardpanel',LCardName)));
  Component.CardPanel(LCardPanel).CardChange(Button.Index);
end;

procedure TViewBaseDBCad.ConfigEditCad(const ASetFocusCodigo:Boolean=True);
begin
  if (FActionState <> asConsult) then
    editCadCodigo.ReadOnly := True
  else
  begin
    editCadCodigo.ReadOnly := False;
    editCadCodigo.SetFocus;
  end;
  if FActionState = asCancel then
  begin
    editCadCodigo.Clear;
  end;
end;

procedure TViewBaseDBCad.ConfigEvents;
begin
  inherited;
  FControllerCad.SetFieldEvents;
end;

{$REGION 'ConfigBtn'}
procedure TViewBaseDBCad.ConfigBtnLeft;
var
  Left: Integer;
begin
  Left := 1;
  if buttonInsert.Visible then
  begin
    buttonInsert.Left := Left;
    Left := Left + buttonInsert.Width;
  end;
  if buttonEdit.Visible then
  begin
//    Left := IfThen(FActionState=asConsult,Left+65,Left);
    buttonEdit.Left := Left;
    Left := Left + buttonEdit.Width;
  end;
  if buttonConsult.Visible then
  begin
    buttonConsult.Left := Left;
    Left := Left + buttonConsult.Width;
  end;
  if buttonDelete.Visible then
  begin
    buttonDelete.Left := Left;
    Left := Left + buttonDelete.Width;
  end;
  if buttonRecursos.Visible then
  begin
    buttonRecursos.Left := Left;
    Left := Left + buttonRecursos.Width;
  end;
  if buttonBrowse.Visible then
  begin
    buttonBrowse.Left := Left;
    Left := Left + buttonBrowse.Width;
  end;
  if panelCtrlNavgator.Visible then
  begin
    panelCtrlNavgator.Left := Left;
    Left := Left + panelCtrlNavgator.Width;
  end;
  //
  if buttonSave.Visible then
  begin
    Left := IfThen(Left<_BtnSaveLeft,_BtnSaveLeft,Left);
    buttonSave.Left := Left;
    Left := Left + buttonSave.Width;
  end;
  if buttonCancel.Visible then
  begin
    Left := IfThen(Left<_BtnCancelLeft,_BtnCancelLeft,Left);
    buttonCancel.Left := Left;
    Left := Left + buttonCancel.Width;
  end;
end;

procedure TViewBaseDBCad.ConfigBtnVisible;
begin
  buttonInsert.Visible    := (FActionState in _BtnActionsVisible);
  buttonEdit.Visible      := (FActionState in _BtnActionsVisible);
  buttonConsult.Visible   := (FActionState in _BtnActionsVisible);
  buttonDelete.Visible    := (FActionState in _BtnActionsVisible);
  buttonRecursos.Visible  := (FActionState in _BtnActionsVisible) and (FPopupRecursoDoOpen);
  buttonBrowse.Visible    := (FActionState in _BtnActionsVisible);
  buttonSave.Visible      := (FActionState in _BtnSaveVisible) and (Database.InEditModes(FModelEntidade.DataSet));
  buttonCancel.Visible    := (FActionState in _BtnCancelVisible);
  ConfigBtnLeft;
end;

procedure TViewBaseDBCad.ConfigBtnVisibleBeforeAction;
begin
  buttonInsert.Visible    := False;
  buttonEdit.Visible      := False;
  buttonConsult.Visible   := False;
  buttonDelete.Visible    := False;
  buttonRecursos.Visible  := False;
  buttonBrowse.Visible    := False;
  buttonSave.Visible      := False;
  buttonCancel.Visible    := True;
  ConfigBtnLeft;
end;
procedure TViewBaseDBCad.ConfigDefaultValues;
begin
  FControllerCad.SetDefaultValues;
end;

{$ENDREGION}

procedure TViewBaseDBCad.editCadCodigoExit(Sender: TObject);
begin
  var LFormat: string := FControllerEntidade.Column_DisplayFormat(FControllerEntidade.Column_ID);
  if (LFormat <> '') and (editCadCodigo.Text <> '') then
    editCadCodigo.Text := Formatar.Custom(editCadCodigo.Text,LFormat);
end;

procedure TViewBaseDBCad.editCadCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  case Key of
//    VK_RETURN: buttonOpen.SetFocus;
//  end;
end;

procedure TViewBaseDBCad.EnableComponents(AEnable: Boolean);
begin
  with cardpanelCadastro do
  begin
    for var i := 0 to Pred(CardCount) do
    begin
      for var c := 0 to Pred(Cards[i].ControlCount) do
        if Cards[i].Controls[c].InheritsFrom(TWinControl) then
        begin
          Cards[i].Controls[c].Enabled := AEnable;
        end;
    end;
  end;
end;

procedure TViewBaseDBCad.FormShow(Sender: TObject);
begin
  inherited;
  FPopupRecursoDoOpen   := Component.PopupMenu(menuRecursos).IsItemVisible;
  FPopupRecursoVisible  := False;
  OnButtonClick(buttonCancel);
  EnableComponents(False);
//  panelCadastro.Enabled := False;
end;

procedure TViewBaseDBCad.OnFormCreate;
begin
  FActionState := asClose;
  FControllerEntidade := TControllerEntidade.New(FModelEntidade);
  datasourceDB.DataSet := FModelEntidade.DataSet;
  //configura posicionamento do checkbox Inativo;
  labelCadNome.Visible := dbeditCadNome.Visible;
  if (dbcheckboxINATIVO.Visible) and (not dbeditCadNome.Visible) then
    dbcheckboxINATIVO.Left := 216;

  inherited;
end;

procedure TViewBaseDBCad.ScrollTable(AActionScroll: string);
begin
//  Screen.Cursor := crHourGlass;
//  FMainTable.DisableControls;
//  try
//    if FActionState = asNull      then
//      DoTableOpen;
//    if FMainTable.RecordCount = 0  then
//      Exit;
//    case IndexStr(AActionScroll.ToLower,['anterior','proximo','primeiro','ultimo']) of
//      0: begin
//           if FMainTable.RecNo = 1 then
//             FMainTable.Last
//           else
//             FMainTable.Prior;
//         end;
//      1: begin
//           if FMainTable.RecNo = FMainTable.RecordCount then
//             FMainTable.First
//           else
//             FMainTable.Next;
//         end;
//      2: FMainTable.First;
//      3: FMainTable.Last;
//    end;
//  finally
//    FMainTable.EnableControls;
//    Screen.Cursor := crDefault;
//  end;
end;


//initialization
//  RegisterClass(TViewBaseDBCad);
//
//finalization
//  UnRegisterClass(TViewBaseDBCad);

end.
