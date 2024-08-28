unit View.Base.DB.Cad;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Controller.Interfaces,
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
  View.Base.DB,
  Model.Entidade.Interfaces;

type
  TViewBaseDBCad = class(TViewBaseDB)
    buttonEdit: TBitBtn;
    buttonAnterior: TBitBtn;
    buttonConsult: TBitBtn;
    buttonCancel: TBitBtn;
    buttonDelete: TBitBtn;
    buttonGerarId: TBitBtn;
    buttonHelp: TSpeedButton;
    buttonInsert: TBitBtn;
    buttonOpen: TBitBtn;
    buttonPrimeiro: TBitBtn;
    buttonBrowse: TBitBtn;
    buttonProximo: TBitBtn;
    buttonRecursos: TBitBtn;
    buttonSave: TBitBtn;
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
    procedure buttonInsertClick(Sender: TObject);
    procedure buttonOpenClick(Sender: TObject);
    procedure buttonRecursosClick(Sender: TObject);
    procedure editCadCodigoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    function CanStateChange(AActName: string): Boolean;
    procedure ConfigBtnVisible;
    procedure ConfigEditCad(const ASetFocusCodigo:Boolean=True);
    //DoActions
    procedure DoAction;
    procedure DoActionBrowse;
    procedure DoActionCancel;
    procedure DoActionCopy;
    procedure DoActionDelete;
    procedure DoActionEdit;
    procedure DoActionInsert;
    procedure DoActionOpen;
    procedure DoActionSave;
    //OnButtonClick
    procedure OnButtonClick(ASender:TComponent);
    procedure OnButtonClickBrowse;
    procedure OnButtonClickCancel;
    procedure OnButtonClickConsult;
    procedure OnButtonClickDelete;
    procedure OnButtonClickEdit;
    procedure OnButtonClickInsert;
    procedure OnButtonClickSave;
    //
    procedure ScrollTable(AActionScroll: string); virtual;
  public
    { Public declarations }
    FControllerEntidade: iControllerEntidade;
    FControllerForm: iControllerForm;
    FModelEntidade: iModelEntidade;
  protected
    { Protected declarations }
    FPopupRecursoVisible: Boolean;
    // <View.Base.DB.Cad> inheritance methods (usar override)
    procedure OnButtonClickCopy; virtual;
    // <View.Base.DB> inherited methods (usar override)
    procedure ConfigEvents; override;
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
  System.MyUtils,
  Tools4D,
  Tools4D.Router,
  Tools4D.Types;

{$R *.dfm}

{$REGION 'OnButtonClick'}
procedure TViewBaseDBCad.OnButtonClick(ASender:TComponent);
begin
  if not CanStateChange(Copy(ASender.Name,7,Length(ASender.Name))) then
    Exit;
  FActionState := GetActionState(Copy(ASender.Name,7,Length(ASender.Name)));
  ConfigBtnVisible;
  case FActionState of
    asBrowse:   OnButtonClickBrowse;
    asCancel:   OnButtonClickCancel;
    asConsult:  OnButtonClickConsult;
    asDelete:   OnButtonClickDelete;
    asEdit:     OnButtonClickEdit;
    asInsert:   OnButtonClickInsert;
    asNull:     OnButtonClickCancel;
    asSave:     OnButtonClickSave;
  end;
end;

procedure TViewBaseDBCad.OnButtonClickBrowse;
begin
  //Implementar tela de consulta;
end;

procedure TViewBaseDBCad.OnButtonClickCancel;
begin
  editCadCodigo.ReadOnly := True;
  editCadCodigo.Clear;
end;

procedure TViewBaseDBCad.OnButtonClickConsult;
begin
  buttonCancel.Left := 455;
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickCopy;
begin
  //implementar método de cópia de cadastro;
end;

procedure TViewBaseDBCad.OnButtonClickDelete;
begin
  buttonCancel.Left := 271;
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickEdit;
begin
  buttonSave.Left := 141;
  buttonCancel.Left := 271;
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickInsert;
begin
  buttonSave.Left := 141;
  buttonCancel.Left := 271;
  editCadCodigo.ReadOnly := False;
  editCadCodigo.SetFocus;
end;

procedure TViewBaseDBCad.OnButtonClickSave;
begin
  DoActionSave;
end;
{$ENDREGION}

{$REGION 'DoAction'}
procedure TViewBaseDBCad.DoAction;
begin
  case FActionState of
    asBrowse:   DoActionBrowse;
    asCancel:   DoActionCancel;
    asConsult:  DoActionOpen;
    asCopy:     DoActionCopy;
    asDelete:   DoActionDelete;
    asEdit:     DoActionEdit;
    asInsert:   DoActionInsert;
    asNull:     DoActionCancel;
    asSave:     DoActionSave;
  end;
end;

procedure TViewBaseDBCad.DoActionBrowse;
begin
//todo: Implementar tela de pesquisa de cadastro.
end;

procedure TViewBaseDBCad.DoActionCancel;
begin
  labelAcao.Caption := '';
  FControllerEntidade.Cancel;
end;

procedure TViewBaseDBCad.DoActionOpen;
begin
  if not FControllerEntidade.Open(editCadCodigo.Text) then
  begin
    MyMessage.Error('Pesquisar',Concat('A pesquisa não encontrou nenhum resultado.',sLineBreak,
      'Altere as condições do filtro e tente novamente.'));
    OnButtonClick(buttonCancel);
  end;
end;

procedure TViewBaseDBCad.DoActionCopy;
begin
  // Implementar no formulário herdado;
end;

procedure TViewBaseDBCad.DoActionDelete;
begin
  FControllerEntidade.Delete;
end;

procedure TViewBaseDBCad.DoActionEdit;
begin
  labelAcao.Caption := 'Alterar';
  editCadCodigo.ReadOnly := True;
  FControllerEntidade.Edit;
end;

procedure TViewBaseDBCad.DoActionInsert;
begin
  labelAcao.Caption := 'Incluir';
  editCadCodigo.ReadOnly := True;
  if not FModelEntidade.Open(editCadCodigo.Text) then
  begin
    FControllerEntidade.Close;
    FControllerEntidade.Append;
  end
  else
  begin
    MyMessage.Atencao('Incluir',Concat('O código informado já existe!',sLineBreak,
      'Defina outro código e tente novamente.'));
    editCadCodigo.Clear;
    editCadCodigo.ReadOnly := False;
    editCadCodigo.SetFocus;
  end;
end;

procedure TViewBaseDBCad.DoActionSave;
var
  LFocusedControl: TWinControl;
begin
  LFocusedControl := GetFocusedControl(Self);
  try
    Screen.Cursor := crHourGlass;
    panelCtrl.SetFocus;
    if FControllerEntidade.ApplyUpdates then
      OnButtonClick(buttonConsult);
  finally
    if Assigned(LFocusedControl) then
      LFocusedControl.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;
{$ENDREGION}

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

function TViewBaseDBCad.CanStateChange(AActName: string): Boolean;
begin
  Result := not (FActionState in asEditModes);
  if not Result then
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
  FControllerForm.SetFieldEvents;
end;

procedure TViewBaseDBCad.ConfigBtnVisible;
begin
  buttonEdit.Visible      := FActionState in BtnAlterarVisible;
  buttonConsult.Visible   := FActionState in BtnBuscarVisible;
  buttonCancel.Visible    := FActionState in BtnDesfazerVisible;
  buttonDelete.Visible    := FActionState in BtnExcluirVisible;
  buttonRecursos.Visible  := FActionState in BtnRecursosVisible;
  buttonInsert.Visible    := FActionState in BtnIncluirVisible;
  buttonBrowse.Visible    := FActionState in BtnProcurarVisible;
  buttonSave.Visible      := FActionState in BtnSalvarVisible;
end;

procedure TViewBaseDBCad.editCadCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN: buttonOpen.SetFocus;
  end;
end;

procedure TViewBaseDBCad.FormShow(Sender: TObject);
begin
  inherited;
  FPopupRecursoVisible := False;
  OnButtonClick(buttonCancel);
end;

procedure TViewBaseDBCad.OnFormCreate;
begin
  FActionState := asCancel;
  FControllerEntidade := TControllerEntidade.New(FModelEntidade);
  datasourceDB.DataSet := FModelEntidade.DataSet;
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
