unit View.Base.DB.Cad;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Controller.Cad.Comum,
  Controller.Interfaces,
  Data.DB,
  Model.Entidade.Interfaces,
  System.Actions,
  System.Classes,
  System.ImageList,
  System.StrUtils,
  System.SysUtils,
  System.Variants,
  Unitool.Base.Types,
  Unitool.Search.Classes,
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
  View.Base.DB, Vcl.WinXPanels, Vcl.CategoryButtons;

type
  TViewBaseDBCad = class(TViewBaseDB)
    actionCadastro: TActionList;
    buttonPrior: TBitBtn;
    buttonBrowse: TBitBtn;
    buttonCancel: TBitBtn;
    buttonConsult: TBitBtn;
    buttonDelete: TBitBtn;
    buttonEdit: TBitBtn;
    buttonGerarId: TBitBtn;
    buttonHelp: TSpeedButton;
    buttonInsert: TBitBtn;
    buttonOpen: TBitBtn;
    buttonFirst: TBitBtn;
    buttonNext: TBitBtn;
    buttonRecursos: TBitBtn;
    buttonSave: TBitBtn;
    buttonLast: TBitBtn;
    checkboxInativo: TCheckBox;
    editCadCodigo: TEdit;
    editCadNome: TEdit;
    labelAcao: TLabel;
    labelCadCodigo: TLabel;
    labelCadNome: TLabel;
    menuRecCopiar: TMenuItem;
    menuRecursos: TPopupMenu;
    panelControleFundo: TPanel;
    panelCtrl: TPanel;
    panelCtrlNavegatorLN: TPanel;
    panelCtrlNavgator: TPanel;
    panelLegenda: TPanel;
    panelLine02: TPanel;
    panelTb: TPanel;
    panelTbHelp: TPanel;
    panelToolBarFundo: TPanel;
    panelmenuCadastro: TPanel;
    lineCadastro: TPanel;
    menuCadastro: TCategoryButtons;
    cardpanelCadastro: TCardPanel;
    cadrPageControl: TCard;
    cardCadastro: TCard;
    pageCadastro: TPageControl;
    actCadastro: TAction;
    groupCadastro: TGroupBox;
    procedure actMenuExecute(Sender: TObject);
    procedure buttonActionClick(Sender: TObject);
    procedure buttonCrudClick(Sender: TObject);
    procedure buttonRecursosClick(Sender: TObject);
    procedure buttonScrollClick(Sender: TObject);
    procedure editCodExit(Sender: TObject);
    procedure editIdEnter(Sender: TObject);
    procedure editIdExit(Sender: TObject);
    procedure editIdKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure editOnlyNumberKeyPress(Sender: TObject; var Key: char);
    procedure editTelefoneChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    FOpenCad: Boolean;
    FNextIdAvailable: Boolean;
    function CanStateChange(AActName: string): Boolean;
    function FormatCodeMask(AValue: string): string;
    function SetBtnLeft(ABtn: TCustomButton; ALeft: Integer = 0): Integer;
    function SetPnlLeft(APnl: TPanel; ALeft: Integer = 0): Integer;
    procedure ConfigBtnLeft;
    procedure ConfigBtnVisible;
    procedure ConfigEditCad(const ASetFocusCodigo: Boolean=True);
    procedure EnableComponents(AEnable: Boolean);
    procedure GerarId;
    procedure LoadCadValues(AClear: Boolean = False);
    procedure ScrollTable(AActionScroll: string);
    procedure ScrollTableNext(AOldRecNo: Integer);
    procedure ScrollTablePrior(AOldRecNo: Integer);
    //    DoActions
    function DoAction: Boolean;
    //function DoActionBrowse: Boolean;
    function DoActionCancel: Boolean;
    function DoActionClose: Boolean;
    function DoActionCopy: Boolean;
    function DoActionDelete: Boolean;
    function DoActionEdit: Boolean;
    function DoActionInsert: Boolean;
    function DoActionOpen: Boolean;
    function DoActionSave: Boolean;
    //  OnButtonClick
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
    FBrowser: TUSBrowser;
    FControllerCad: iControllerCad;
    FControllerCadComum: iControllerCadComum;
    FControllerEntidade: iControllerEntidade;
    FModelEntidade: iModelEntidade;
    //OnOpenCad
    constructor Create(AOwner: TComponent; const AActionState: TActionState; AOpenCad: Boolean=True); overload;
    class function New(AOwner: TComponent; const AActionState: TActionState; AOpenCad: Boolean=True): TViewBaseDBCad; overload;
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
  end;

var
  ViewBaseDBCad: TViewBaseDBCad;

implementation

uses
  App.Manager,
  Controller.Entidade,
  Model.Connection,
  System.Math,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.NodusDB.Manager,
  Unitool.NodusDB.Manager.DataSet,
  View.Base.Browser;

{$R *.dfm}

{$REGION 'NoComponents Events Implementation'}
procedure TViewBaseDBCad.actMenuExecute(Sender: TObject);
begin
  Manager.CardChange(cardpanelCadastro,TAction(Sender).Name);
end;

procedure TViewBaseDBCad.buttonActionClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  case IndexStr(Copy(TComponent(Sender).Name,7,Length(TComponent(Sender).Name)),['Open','GerarId']) of
    0: DoAction;
    1: GerarId;
  end;
  Screen.Cursor := crDefault;
end;

procedure TViewBaseDBCad.buttonCrudClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  OnButtonClick(TComponent(Sender));
  Screen.Cursor := crDefault;
end;

procedure TViewBaseDBCad.buttonScrollClick(Sender: TObject);
begin
  ScrollTable(StringReplace(TComponent(Sender).Name,'button','',[rfReplaceAll]));
end;

procedure TViewBaseDBCad.editCodExit(Sender: TObject);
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
  var LReturned: TComponent := UComponent.Helper.FindComponent(Self,LRetrunedName,True);
  FControllerCadComum.editIdExit(TComponent(Sender),LReturned,labelStbarCadastro);
end;

procedure TViewBaseDBCad.editIdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  FControllerCadComum.editIdKeyDown(TComponent(Sender),Key,Shift);
end;

procedure TViewBaseDBCad.editOnlyNumberKeyPress(Sender: TObject; var Key: char);
begin
  UComponent.Helper.OnlyNumberKeyPress(Sender,Key);
end;

procedure TViewBaseDBCad.editTelefoneChange(Sender: TObject);
begin
  UComponent.Helper.PhoneNumberChange(Sender);
end;
{$ENDREGION}

{$REGION 'ConfigBtn'}
function TViewBaseDBCad.SetBtnLeft(ABtn: TCustomButton; ALeft: Integer = 0): Integer;
begin
  Result := ALeft;
  if ABtn.Visible then
  begin
    ABtn.Left := ALeft;
    Result := Result +ABtn.Width;
  end;
end;

function TViewBaseDBCad.SetPnlLeft(APnl: TPanel; ALeft: Integer = 0): Integer;
begin
  Result := ALeft;
  if APnl.Visible then
  begin
    APnl.Left := ALeft;
    Result := Result +APnl.Width;
  end;
end;

procedure TViewBaseDBCad.ConfigBtnLeft;
var
  Left: Integer;
begin
  Left := SetBtnLeft(buttonInsert,1);
  Left := SetBtnLeft(buttonEdit,Left);
  Left := SetBtnLeft(buttonConsult,Left);
  Left := SetBtnLeft(buttonDelete,Left);
  Left := SetBtnLeft(buttonRecursos,Left);
  Left := SetBtnLeft(buttonBrowse,Left);
  Left := SetPnlLeft(panelCtrlNavgator,Left);
  Left := SetBtnLeft(buttonSave,IfThen(Left<_BtnSaveLeft,_BtnSaveLeft,Left));
  SetBtnLeft(buttonCancel,IfThen(Left<_BtnCancelLeft,_BtnCancelLeft,Left));
end;

procedure TViewBaseDBCad.ConfigBtnVisible;
begin
  buttonOpen.Visible := not (FActionState in [asCancel,asBrowse]);
  buttonGerarId.Visible := (FActionState in [asInsert]) and FNextIdAvailable;
  buttonInsert.Visible := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonEdit.Visible := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonConsult.Visible := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonDelete.Visible := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonRecursos.Visible := (FActionState in _BtnActionsVisible) and (FPopupRecursoDoOpen) and (not FOpenCad);
  buttonBrowse.Visible := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  panelCtrlNavgator.Visible := (FActionState in _BtnActionsVisible) and (not FOpenCad);
  buttonSave.Visible := (FActionState in _BtnSaveVisible) and (UNodusDB.Manager.DataSet(FModelEntidade.DataSet).InEditModes);
  buttonCancel.Visible := (FActionState in _BtnCancelVisible);
  ConfigBtnLeft;
end;
{$ENDREGION}

{$REGION 'DoAction'}
function TViewBaseDBCad.DoAction: Boolean;
begin
  Result := False;
  try
    Screen.Cursor := crHourGlass;
    case FActionState of
      asBrowse: Result := DoActionOpen;
      asCancel: Result := DoActionCancel;
      asClose: Result := DoActionClose;
      asConsult: Result := DoActionOpen;
      asCopy: Result := DoActionCopy;
      asDelete: Result := DoActionDelete;
      asEdit: Result := DoActionEdit;
      asInsert: Result := DoActionInsert;
      asNull: Result := DoActionCancel;
      asSave: Result := DoActionSave;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

//function TViewBaseDBCad.DoActionBrowse: Boolean;
//begin
//  Result := DoActionOpen;
//end;

function TViewBaseDBCad.DoActionCancel: Boolean;
begin
  Result := False;
  if FOpenCad then
    Exit;
  if FControllerEntidade.Cancel then
  begin
    FControllerEntidade.Close;
    LoadCadValues(True);
    for var i := 0 to Pred(Self.ComponentCount) do
    begin
      if Self.Components[i].ClassType = TEdit then
        TEdit(Self.Components[i]).Clear;
    end;
    Result := True;
  end;
end;

function TViewBaseDBCad.DoActionClose: Boolean;
begin
  Result := FControllerEntidade.Close;
end;

function TViewBaseDBCad.DoActionOpen: Boolean;
begin
  editCadCodigo.ReadOnly := True;
  Result := FControllerEntidade.Open(editCadCodigo.Text);
  if not Result then
  begin
    Manager.NewMessage.Error(GetActionName(FActionState),'O código informado não está cadastrado!');
    if FActionState = asCancel then
      OnButtonClick(buttonCancel);
  end
  else
  begin
    LoadCadValues;
    FControllerCad.LoadValues(Self);
    ConfigBtnVisible;
  end;
end;

function TViewBaseDBCad.DoActionCopy: Boolean;
begin
  Result := False;
  // Implementar no formulário herdado;
end;

function TViewBaseDBCad.DoActionDelete: Boolean;
begin
  Result := False;
  if DoActionOpen then
  begin
    Result := FControllerEntidade.Delete;
    if Result then
    begin
      editCadCodigo.Clear;
      FControllerEntidade.Close;
      Manager.NewMessage.Confirmation('Excluir',Concat('O registro foi excluído!'));
    end;
  end;
end;

function TViewBaseDBCad.DoActionEdit: Boolean;
begin
  Result := False;
  editCadCodigo.ReadOnly := True;
  if DoActionOpen then
  begin
    Result := True;
    FControllerEntidade.Edit;
    FControllerCad.LoadValues(Self);
    panelLegenda.Color := $00B0FFB0;
    buttonSave.Visible := True;
    ConfigBtnLeft;
    if FOpenCad then
      Exit;
    DoSetFocus;
  end;
end;

function TViewBaseDBCad.DoActionInsert: Boolean;
begin
  Result := False;
  editCadCodigo.ReadOnly := True;
  //    verifica se já existe um cadastro com o código digitado:
  if not FControllerEntidade.Open(editCadCodigo.Text) then
  begin
    //    se não existe prepara o formulario para inserir novo registro:
    Result := True;
    FControllerEntidade.Close;
    FControllerEntidade.Append;
    panelLegenda.Color := $00FFC082;
    buttonOpen.Visible := False;
    buttonGerarId.Visible := False;
    buttonSave.Visible := True;
    ConfigBtnLeft;
    ConfigDefaultValues;
    DoSetFocus;
  end
  else
  begin
    //    se já existe prepara o formulario para digitação de novo código:
    Manager.NewMessage.Warning('Incluir','O código informado já existe.' +sLineBreak
      +'Insira outro valor e tente novamente.');
    FControllerEntidade.Close;
    editCadCodigo.Clear;
    editCadCodigo.ReadOnly := False;
    UComponent.Helper.SetFocus(editCadCodigo);
  end;
end;

function TViewBaseDBCad.DoActionSave: Boolean;
var
  LFocusedControl: TWinControl;
begin
  Result := False;
  LFocusedControl := GetFocusedControl(Self);
  try
    Screen.Cursor := crHourGlass;
    UComponent.Helper.SetFocus(editCadCodigo);
    if FControllerEntidade.ApplyUpdates(editCadCodigo.Text,FActionState) then
    begin
      Result := True;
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
var
  LActionState: TActionState;
begin
  if not CanStateChange(Copy(ASender.Name,7,Length(ASender.Name))) then
    Exit;
  LActionState := FActionState;
  FActionState := GetActionState(Copy(ASender.Name,7,Length(ASender.Name)));
  editCadCodigo.Enabled := IIf(editCadCodigo.Enabled,True,FActionState in _EnableCadCod);
  case FActionState of
    asBrowse: OnButtonClickBrowse;
    asCancel:
    begin
      OnButtonClickCancel;
      DoAction;
      if FOpenCad then
        Exit;
      UComponent.Helper.SetFocus(buttonInsert);
    end;
    asConsult: OnButtonClickConsult;
    asDelete: OnButtonClickDelete;
    asEdit: OnButtonClickEdit;
    asInsert: OnButtonClickInsert;
    asNull: OnButtonClickCancel;
    asSave: OnButtonClickSave(LActionState);
  end;
  ConfigBtnVisible;
  EnableComponents(FActionState in _EnabledControl);
end;

procedure TViewBaseDBCad.OnButtonClickBrowse;
var
  LEnabled: Boolean;
begin
  if TViewBaseBrowser.Start(Application,modelConnection.FSQLMonitor).Browser(FBrowser) then
  begin
    LEnabled := editCadCodigo.Enabled;
    editCadCodigo.Enabled := True;
    editCadCodigo.Text := FormatCodeMask(FBrowser.OutValue_CODE);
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
  UComponent.Helper.SetFocus(editCadCodigo);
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
  UComponent.Helper.SetFocus(editCadCodigo);
end;

procedure TViewBaseDBCad.OnButtonClickEdit;
begin
  labelAcao.Caption := 'Alterar';
  editCadCodigo.ReadOnly := False;
  UComponent.Helper.SetFocus(editCadCodigo);
end;

procedure TViewBaseDBCad.OnButtonClickInsert;
begin
  labelAcao.Caption := 'Incluir';
  editCadCodigo.ReadOnly := False;
  UComponent.Helper.SetFocus(editCadCodigo);
end;

procedure TViewBaseDBCad.OnButtonClickSave(AInActionState: TActionState);
begin
  FActionState := AInActionState;
  DoActionSave;
end;

procedure TViewBaseDBCad.buttonRecursosClick(Sender: TObject);
begin
  inherited;
  if FPopupRecursoVisible then
  begin
    UComponent.PopupMenu(menuRecursos).Close;
    FPopupRecursoVisible := False;
  end
  else
  begin
    UComponent.PopupMenu(menuRecursos).Open(buttonRecursos,ppTopLeft);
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
  if UNodusDB.Manager.DataSet(FModelEntidade.DataSet).InEditModes then
  begin
    Result := Manager.NewMessage.Dialog(AActName,Concat('As informações que não foram salvas serão perdidas.',
      sDblLineBreak,'Deseja continuar?'),dfNo,mdYesNo,mtyWarning);
  end;
end;

procedure TViewBaseDBCad.ConfigEditCad(const ASetFocusCodigo:Boolean=True);
begin
  if (FActionState <> asConsult) then
    editCadCodigo.ReadOnly := True
  else
  begin
    editCadCodigo.ReadOnly := False;
    UComponent.Helper.SetFocus(editCadCodigo);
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

constructor TViewBaseDBCad.Create(AOwner: TComponent; const AActionState: TActionState; AOpenCad: Boolean = True);
begin
  FActionState := AActionState;
  FOpenCad := AOpenCad;
  inherited Create(AOwner);
end;

procedure TViewBaseDBCad.EnableComponents(AEnable: Boolean);
var
  i, c: Integer;
begin
  checkboxInativo.Enabled := AEnable;
  with pageCadastro do
  begin
    for i := 0 to Pred(PageCount) do
      for c := 0 to Pred(Pages[i].ControlCount) do
      begin
        with Pages[i].Controls[c] do
          if InheritsFrom(TWinControl) then
            Enabled := AEnable;
      end;
  end;
end;

function TViewBaseDBCad.FormatCodeMask(AValue: string): string;
begin
  Result := AValue;
  var LFormat: string := FControllerEntidade.ColumnDisplayFormat(FControllerEntidade.ColumnID);
  if (LFormat<>'') and (AValue<>'') then Result := UFormat.Custom(AValue,LFormat);
end;

procedure TViewBaseDBCad.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(FBrowser) then FreeAndNil(FBrowser);
  inherited FormClose(Sender,Action);
end;

procedure TViewBaseDBCad.FormKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #27 then
    buttonCrudClick(buttonCancel);
end;

procedure TViewBaseDBCad.GerarId;
begin
  editCadCodigo.Text := FormatCodeMask(FControllerEntidade.NextID);
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.LoadCadValues(AClear: Boolean = False);
var
  LField: TField;
begin
  //  campo ID
  LField := FControllerEntidade.FieldID;
  if (LField <> nil) and (editCadCodigo.Visible) then
    editCadCodigo.Text := IIf(AClear,'',FormatCodeMask(LField.AsString));
  //  campo NOME
  LField := FModelEntidade.DataSet.FindField('NOME');
  if (LField <> nil) and (editCadNome.Visible) then
    editCadNome.Text := IIf(AClear,'',LField.AsString);
  //  campo INATIVO
  LField := FModelEntidade.DataSet.FindField('INATIVO');
  if (LField <> nil) and (checkboxInativo.Visible) then
    checkboxInativo.Checked := (LField.AsString = 'S');
end;

procedure TViewBaseDBCad.OnFormCreate;
begin
  if not (FActionState in [asEdit,asInsert]) then
    FActionState := asClose;
  //configura interfaces de controle do cadastro:
  FControllerCadComum := TControllerCadComum.New;
  FControllerEntidade := TControllerEntidade.New(FModelEntidade);
  FBrowser := FControllerCad.Browser;
  FNextIdAvailable := (FControllerEntidade.GenID <> '');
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
  pageCadastro.ActivePageIndex := 0;
  FPopupRecursoDoOpen := UComponent.PopupMenu(menuRecursos).IsItemVisible;
  FPopupRecursoVisible := False;
  UComponent.Helper.RoundBorder(panelLegenda,5,5);
  editCadCodigo.Enabled := False;
  if not FOpenCad then
  begin
    OnButtonClick(buttonCancel);
    UComponent.Helper.SetFocus(buttonInsert);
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
var
  LOldRecNo: Integer;
begin
  Screen.Cursor := crHourGlass;
  FModelEntidade.DataSet.DisableControls;
  LOldRecNo := FModelEntidade.DataSet.RecNo;
  try
    if FModelEntidade.DataSet.RecordCount = 0 then
    begin
      if not FControllerEntidade.Open then
      begin
        FControllerEntidade.Close;
        Exit;
      end;
    end;
    case IndexStr(AActionScroll,['First','Prior','Next','Last']) of
      0: FModelEntidade.DataSet.First;
      1: ScrollTablePrior(LOldRecNo);
      2: ScrollTableNext(LOldRecNo);
      3: FModelEntidade.DataSet.Last;
    end;
    if FModelEntidade.DataSet.RecordCount = 0 then
    begin
      FActionState := asCancel;
      labelAcao.Caption := '';
      panelLegenda.Color := clWhite;
    end
    else
    begin
      FActionState := asConsult;
      labelAcao.Caption := 'Consultar';
      panelLegenda.Color := clWhite;
      editCadCodigo.ReadOnly := False;
    end;
    LoadCadValues(FModelEntidade.DataSet.RecordCount = 0);
    ConfigBtnVisible;
  finally
    FModelEntidade.DataSet.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TViewBaseDBCad.ScrollTableNext(AOldRecNo: Integer);
begin
  // todo: Alterar método:
  //  Quanto já existe um registro em memória na tabela, a condição if sempre vai dar verdadeiro.
  //  O método deve ser alterado para que haja uma verificação de quantos registros existem na tabela
  //  para então definir qual evento deve ser invocado;

  if (FModelEntidade.DataSet.RecNo = FModelEntidade.DataSet.RecordCount) or
     (AOldRecNo = 0)
  then
    FModelEntidade.DataSet.First
  else
    FModelEntidade.DataSet.Next;
end;

procedure TViewBaseDBCad.ScrollTablePrior(AOldRecNo: Integer);
begin
  if AOldRecNo = 0 then
    FModelEntidade.DataSet.First
  else
  if AOldRecNo = 1 then
    FModelEntidade.DataSet.Last
  else
    FModelEntidade.DataSet.Prior;
end;

//initialization
//  RegisterClass(TViewBaseDBCad);
//
//finalization
//  UnRegisterClass(TViewBaseDBCad);

{<summary>
  Dimensoes do cadastro exibido dentro do container
  no contexto de menu:
      Heigth:  621
      Width:  1360
</summary>}

end.
