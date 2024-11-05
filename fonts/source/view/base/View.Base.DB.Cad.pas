unit View.Base.DB.Cad;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Controller.Cad.Comum,
  Controller.Interfaces,
  Data.DB,
  Model.Entidade.Interfaces,
  Search.Classes,
  System.Actions,
  System.Classes,
  System.ImageList,
  System.StrUtils,
  System.SysUtils,
  System.Variants,
  Tools4D.Types,
  Vcl.ActnList,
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
  View.Base.DB;

type
  TViewBaseDBCad = class(TViewBaseDB)
    actionCadastro: TActionList;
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
    checkboxInativo: TCheckBox;
    editCadCodigo: TEdit;
    editCadNome: TEdit;
    labelAcao: TLabel;
    labelCadCodigo: TLabel;
    labelCadNome: TLabel;
    menuRecCopiar: TMenuItem;
    menuRecursos: TPopupMenu;
    pageCadastro: TPageControl;
    panelControleFundo: TPanel;
    panelCtrl: TPanel;
    panelCtrlNavegatorLN: TPanel;
    panelCtrlNavgator: TPanel;
    panelLegenda: TPanel;
    panelLine02: TPanel;
    panelTb: TPanel;
    panelTbHelp: TPanel;
    panelToolBarFundo: TPanel;
    procedure buttonAnteriorClick(Sender: TObject);
    procedure buttonInsertClick(Sender: TObject);
    procedure buttonOpenClick(Sender: TObject);
    procedure buttonRecursosClick(Sender: TObject);
    procedure editCadCodigoExit(Sender: TObject);
    procedure editIdEnter(Sender: TObject);
    procedure editIdExit(Sender: TObject);
    procedure editIdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure editOnlyNumberKeyPress(Sender: TObject; var Key: char);
    procedure editTelefoneChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FSBrowse: TSBrowse;
    FOpenCad: Boolean;
    //
    function CanStateChange(AActName: string): Boolean;
    function FormatCodeMask(AValue: string): string;
    function SetBtnLeft(ABtn: TCustomButton; ALeft: Integer = 0): Integer;
    function SetPnlLeft(APnl: TPanel; ALeft: Integer = 0): Integer;
    procedure ConfigBtnLeft;
    procedure ConfigBtnVisible;
    procedure ConfigBtnVisibleBeforeAction;
    procedure ConfigEditCad(const ASetFocusCodigo:Boolean=True);
    procedure ConfigLegenda(ALegenda: string; AColor: TColor);
    procedure EnableComponents(AEnable: Boolean);
    procedure LoadCadValues(AClear: Boolean = False);
    procedure ScrollTable(AActionScroll: string);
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
  public
    { Public declarations }
    FControllerCad: iControllerCad;
    FControllerCadComum: iControllerCadComum;
    FControllerEntidade: iControllerEntidade;
    FModelEntidade: iModelEntidade;
    //OnOpenCad
    constructor Create(AOwner: TComponent; const AActionState: TActionState; AOpenCad: Boolean = True); overload;
    class function New(AOwner: TComponent; const AActionState: TActionState; AOpenCad: Boolean = True): TViewBaseDBCad; overload;
    function OpenCad(ASender: TComponent): Boolean;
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
    procedure OnFormShow; override;
//    procedure ConfigFields; override;
//    procedure ConfigLoadValues; override;

  end;

var
  ViewBaseDBCad: TViewBaseDBCad;

implementation

uses
  View.Base.Browser,
  Controller.Entidade,
  Model.Connection,
  System.Math,
  System.MyUtils,
  Tools4D,
  Tools4D.Router;

{$R *.dfm}

{$REGION 'ConfigBtn'}
function TViewBaseDBCad.SetBtnLeft(ABtn: TCustomButton; ALeft: Integer = 0): Integer;
begin
  Result := ALeft;
  if ABtn.Visible then
  begin
    ABtn.Left := ALeft;
    Result := Result + ABtn.Width;
  end;
end;

function TViewBaseDBCad.SetPnlLeft(APnl: TPanel; ALeft: Integer = 0): Integer;
begin
  Result := ALeft;
  if APnl.Visible then
  begin
    APnl.Left := ALeft;
    Result := Result + APnl.Width;
  end;
end;

procedure TViewBaseDBCad.ConfigBtnLeft;
var
  Left: Integer;
begin
  Left := SetBtnLeft(buttonInsert,      1);
  Left := SetBtnLeft(buttonEdit,        Left);
  Left := SetBtnLeft(buttonConsult,     Left);
  Left := SetBtnLeft(buttonDelete,      Left);
  Left := SetBtnLeft(buttonRecursos,    Left);
  Left := SetBtnLeft(buttonBrowse,      Left);
  Left := SetPnlLeft(panelCtrlNavgator, Left);
  Left := SetBtnLeft(buttonSave,        IfThen(Left<_BtnSaveLeft,_BtnSaveLeft,Left));
  Left := SetBtnLeft(buttonCancel,      IfThen(Left<_BtnCancelLeft,_BtnCancelLeft,Left));
end;

procedure TViewBaseDBCad.ConfigBtnVisible;
begin
  buttonInsert.Visible    := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonEdit.Visible      := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonConsult.Visible   := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonDelete.Visible    := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonRecursos.Visible  := (FActionState in _BtnActionsVisible) and (FPopupRecursoDoOpen) and (not FOpenCad);
  buttonBrowse.Visible    := (FActionState in _BtnActionsVisible) and (not FOpenCad);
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
  Result := DoActionOpen;
end;

function TViewBaseDBCad.DoActionCancel: Boolean;
begin
  if FOpenCad then
    Exit;
  FControllerEntidade.Cancel;
  FControllerEntidade.Close;
  LoadCadValues(True);
  for var i := 0 to Pred(Self.ComponentCount) do
    if Self.Components[i].ClassType = TEdit then
    begin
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
    OnButtonClick(buttonCancel)
  else
  begin
    LoadCadValues;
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
    Component.SetFocus(editCadCodigo);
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
    if FOpenCad then
      Exit;
    DoSetFocus;
  end
  else
  begin
    MyMessage.Atencao('Alterar',Concat('O código informado não está cadastrado!',sLineBreak,
      'Defina outro código e tente novamente.'));
    FControllerEntidade.Close;
    editCadCodigo.Clear;
    editCadCodigo.ReadOnly := False;
    Component.SetFocus(editCadCodigo);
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
    Component.SetFocus(editCadCodigo);
  end;
end;

function TViewBaseDBCad.DoActionSave: Boolean;
var
  LFocusedControl: TWinControl;
begin
  LFocusedControl := GetFocusedControl(Self);
  try
    Screen.Cursor := crHourGlass;
    Component.SetFocus(editCadCodigo);
    if FControllerEntidade.ApplyUpdates(editCadCodigo.Text,FActionState) then
    begin
      if FOpenCad then
        Self.ModalResult := mrOk
      else
      begin
        OnButtonClick(buttonConsult);
        DoAction;
      end;
    end;
  finally
    if (Assigned(LFocusedControl)) and
       (LFocusedControl.Enabled) and
       (LFocusedControl.Visible)
    then LFocusedControl.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TViewBaseDBCad.DoSetFocus;
begin
  inherited;
  pageCadastro.ActivePageIndex := 0;
end;
{$ENDREGION}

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
      if FOpenCad then
        Exit;
    end;
    asConsult:  OnButtonClickConsult;
    asDelete:   OnButtonClickDelete;
    asEdit:     OnButtonClickEdit;
    asInsert:   OnButtonClickInsert;
    asNull:     OnButtonClickCancel;
    asSave:     OnButtonClickSave(LActionState);
  end;
  ConfigBtnVisible;
  EnableComponents(FActionState in _EnabledControl);
end;

procedure TViewBaseDBCad.OnButtonClickBrowse;
begin
  if TViewBaseBrowser.Start(Application).Browse(FSBrowse) then
  begin
    var LEnabled := editCadCodigo.Enabled;
    editCadCodigo.Enabled := True;
    editCadCodigo.Text := FormatCodeMask(FSBrowse.OutValue_CODE);
    editCadCodigo.Enabled := LEnabled;
    OnButtonClick(buttonConsult);
    DoActionOpen;
  end
  else
    OnButtonClick(buttonCancel);
end;

procedure TViewBaseDBCad.OnButtonClickCancel;
begin
  if FOpenCad then
  begin
    Self.Close;
    Exit;
  end;
  labelAcao.Caption := '';
  panelLegenda.Color := clWhite;
  editCadCodigo.ReadOnly := True;
  editCadCodigo.Clear;
end;

procedure TViewBaseDBCad.OnButtonClickConsult;
begin
  labelAcao.Caption := 'Consultar';
  panelLegenda.Color := clWhite;
  editCadCodigo.ReadOnly := False;
  Component.SetFocus(editCadCodigo);
end;

procedure TViewBaseDBCad.OnButtonClickCopy;
begin
  //implementar método de cópia de cadastro;
end;

procedure TViewBaseDBCad.OnButtonClickDelete;
begin
  labelAcao.Caption := 'Excluir';
  panelLegenda.Color := $00B0B0FF;
  editCadCodigo.ReadOnly := False;
  Component.SetFocus(editCadCodigo);
end;

procedure TViewBaseDBCad.OnButtonClickEdit;
begin
  labelAcao.Caption := 'Alterar';
  editCadCodigo.ReadOnly := False;
  Component.SetFocus(editCadCodigo);
end;

procedure TViewBaseDBCad.OnButtonClickInsert;
begin
  labelAcao.Caption := 'Incluir';
  editCadCodigo.ReadOnly := False;
  Component.SetFocus(editCadCodigo);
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

{$REGION 'OnOpenCad'}
class function TViewBaseDBCad.New(AOwner: TComponent; const AActionState: TActionState; AOpenCad: Boolean = True): TViewBaseDBCad;
begin
  Result := Self.Create(AOwner,AActionState);
end;

function TViewBaseDBCad.OpenCad(ASender: TComponent): Boolean;
begin
  Result := False;
  try
    if FActionState = asEdit then
    begin
      editCadCodigo.Text := ReadValue(ASender);
      DoActionEdit;
    end;
    Self.ShowModal;
    Result := (Self.ModalResult = mrOk);

    if (Result) and (FActionState = asInsert) then
    begin
      WriteValue(ASender,editCadCodigo.Text);
    end;
  finally
    FreeObject(FSBrowse);
  end;
end;
{$ENDREGION}

procedure TViewBaseDBCad.ConfigDefaultValues;
begin
  FControllerCad.SetDefaultValues;
end;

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

procedure TViewBaseDBCad.ConfigEditCad(const ASetFocusCodigo:Boolean=True);
begin
  if (FActionState <> asConsult) then
    editCadCodigo.ReadOnly := True
  else
  begin
    editCadCodigo.ReadOnly := False;
    Component.SetFocus(editCadCodigo);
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

procedure TViewBaseDBCad.ConfigLegenda(ALegenda: string; AColor: TColor);
begin
//
end;

constructor TViewBaseDBCad.Create(AOwner: TComponent; const AActionState: TActionState; AOpenCad: Boolean = True);
begin
  FActionState := AActionState;
  FOpenCad := AOpenCad;
  inherited Create(AOwner);
end;

procedure TViewBaseDBCad.editCadCodigoExit(Sender: TObject);
begin
  editCadCodigo.Text := FormatCodeMask(editCadCodigo.Text);
end;

procedure TViewBaseDBCad.editIdEnter(Sender: TObject);
begin
  FControllerCadComum.editIdEnter(TComponent(Sender),TComponent(labelStbarCadastro));
end;

procedure TViewBaseDBCad.editIdExit(Sender: TObject);
begin
  var LRetrunedName: string := FControllerCadComum.GetReturnedName(TComponent(Sender));
  var LReturned: TComponent := Component.FindComponent(Self,LRetrunedName,True);
  FControllerCadComum.editIdExit(TComponent(Sender),LReturned,labelStbarCadastro);
end;

procedure TViewBaseDBCad.editIdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  FControllerCadComum.editIdKeyDown(TComponent(Sender),Key,Shift);
end;

procedure TViewBaseDBCad.editOnlyNumberKeyPress(Sender: TObject; var Key: char);
begin
  Component.OnlyNumberKeyPress(Sender,Key);
end;

procedure TViewBaseDBCad.editTelefoneChange(Sender: TObject);
begin
  Component.PhoneNumberChange(Sender);
end;

procedure TViewBaseDBCad.EnableComponents(AEnable: Boolean);
begin
  checkboxInativo.Enabled := AEnable;
  with pageCadastro do
  begin
    for var i := 0 to Pred(PageCount) do
      for var c := 0 to Pred(Pages[i].ControlCount) do
        with Pages[i].Controls[c] do
        begin
          if InheritsFrom(TWinControl) then Enabled := AEnable;
        end;
  end;
end;

function TViewBaseDBCad.FormatCodeMask(AValue: string): string;
begin
  Result := AValue;
  var LFormat: string := FControllerEntidade.Column_DisplayFormat(FControllerEntidade.Column_ID);
  if (LFormat <> '') and (AValue <> '') then Result := Formatar.Custom(AValue,LFormat);
end;

procedure TViewBaseDBCad.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if not FOpenCad then
    FreeObject(FSBrowse);

  inherited FormClose(Sender,Action);
end;

procedure TViewBaseDBCad.LoadCadValues(AClear: Boolean = False);
begin
  // campo NOME
  var LField: TField := FModelEntidade.DataSet.FindField('NOME');
  if (TField <> nil) and (editCadNome.Visible) then
    editCadNome.Text := IIf(AClear,'',LField.AsString);
  // campo INATIVO
  LField := FModelEntidade.DataSet.FindField('INATIVO');
  if (TField <> nil) and (checkboxInativo.Visible) then
    checkboxInativo.Checked := (LField.AsString = 'S');
end;

procedure TViewBaseDBCad.OnFormCreate;
begin
  if not (FActionState in [asEdit,asInsert]) then
    FActionState := asClose;

  FControllerCadComum := TControllerCadComum.New;
  FControllerEntidade := TControllerEntidade.New(FModelEntidade);
  FSBrowse := FControllerCad.SBrowse;
  datasourceDB.DataSet := FModelEntidade.DataSet;
  //configura posicionamento do checkbox Inativo;
  labelCadNome.Visible := editCadNome.Visible;
  if (checkboxINATIVO.Visible) and (not editCadNome.Visible) then
    checkboxINATIVO.Left := 216;
  inherited;
end;

procedure TViewBaseDBCad.OnFormShow;
begin
  inherited;
  FPopupRecursoDoOpen   := Component.PopupMenu(menuRecursos).IsItemVisible;
  FPopupRecursoVisible  := False;

  if not FOpenCad then
  begin
    OnButtonClick(buttonCancel);
    EnableComponents(False);
  end
  else
  begin
    ConfigBtnVisible;
    case FActionState of
      asEdit: OnButtonClickEdit;
      asInsert: OnButtonClickInsert;
    end;
  end;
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
