unit Controller.Cad.Empresa;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Search.Classes,
  System.Classes,
  Tools4D.Types,
  Vcl.Forms;

type
  TControllerCadEmpresa = class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
    procedure EnquadramentoGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure EnquadramentoSetText(Sender: TField; const Text: string);
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function SBrowse: TSBrowse;
    procedure LoadValues(AView: TForm);
    procedure SetDefaultValues;
    procedure SetFieldEvents;
  end;

  iControllerViewEmpresa = interface
  ['{C061D6E4-D9C3-448F-A7DA-D5EA60C28817}']
    procedure DoGetValue(Sender: TObject);
    procedure LoadValues;
    procedure OnKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TelefoneMaskEdit(Sender: TObject);
  end;

  TControllerViewEmpresa = class(TInterfacedObject, iControllerViewEmpresa)
  private
  { Private declarations }
    FView: TForm;
    procedure BrowseDialogCidade(AKey: Word);
    procedure BrowseDialogEmpresaGrupo(AKey: Word);
    procedure BrowseDialogEstado(AKey: Word);
    procedure BrowseDialogPais(AKey: Word);
    procedure GetValueCidade;
    procedure GetValueEmpresaGrupo;
    procedure GetValueEstado;
    procedure GetValuePais;
    procedure OnKeyDownCidade(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure OnKeyDownEmpresaGrupo(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure OnKeyDownEstado(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure OnKeyDownPais(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure OpenCadCidade(ActionState: TActionState);
    procedure OpenCadEmpresaGrupo(ActionState: TActionState);
    procedure OpenCadEstado(ActionState: TActionState);
    procedure OpenCadPais(ActionState: TActionState);
  public
  { Public declarations }
    constructor Create(AView: TForm);
    destructor Destroy; override;
    class function New(AView: TForm) : iControllerViewEmpresa;
  { declarations of iControllerViewEmpresa }
    procedure DoGetValue(Sender: TObject);
    procedure LoadValues;
    procedure OnKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TelefoneMaskEdit(Sender: TObject);
  end;

const _ComponentName: array[0..3] of string = (
  'ID_EMPRESA_GRUPO','ID_CIDADE','ID_ESTADO','ID_PAIS');

implementation

uses
  // Winapi
  Winapi.Windows,
  //
  Controller.Cad.Comum,
  System.MyUtils,
  System.MyUtils.BrowseClass,
  System.StrUtils,
  System.SysUtils,
  Tools4D,
  Tools4D.Router,
  Vcl.DBCtrls,
  Vcl.Mask,
  View.CadTab.Empresa;

{ TControllerCadEmpresa }

constructor TControllerCadEmpresa.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

destructor TControllerCadEmpresa.Destroy;
begin

  inherited;
end;

procedure TControllerCadEmpresa.EnquadramentoGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
  Text := TControllerCadComum.New.EnquadramentoGetText(Sender);
end;

procedure TControllerCadEmpresa.EnquadramentoSetText(Sender: TField;
  const Text: string);
begin
  Sender.AsString := TControllerCadComum.New.EnquadramentoSetText(Text);
end;

procedure TControllerCadEmpresa.LoadValues(AView: TForm);
begin
  if FDataSet.RecordCount = 0 then
    Exit;
  TControllerViewEmpresa.New(AView).LoadValues;
end;

class function TControllerCadEmpresa.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadEmpresa.SBrowse: TSBrowse;
begin
  Result := TBrowseClass.New.Empresa;
end;

procedure TControllerCadEmpresa.SetDefaultValues;
begin
  try
    if not TControllerCadComum.New.InEditMode(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('INATIVO').AsString := 'N';
      FieldByName('ID_ENQUADRAMENTO').AsString := '0';
    end;
    FDataSet.FieldByName('TEL1_ROT').AsString := 'Telefone.1';
    FDataSet.FieldByName('TEL2_ROT').AsString := 'Telefone.2';
    FDataSet.FieldByName('TEL3_ROT').AsString := 'Telefone.3';
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

procedure TControllerCadEmpresa.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('ID_ENQUADRAMENTO').OnGetText := EnquadramentoGetText;
      FieldByName('ID_ENQUADRAMENTO').OnSetText := EnquadramentoSetText;
    end;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

{ TControllerViewEmpresa }

procedure TControllerViewEmpresa.BrowseDialogCidade(AKey: Word);
begin

end;

procedure TControllerViewEmpresa.BrowseDialogEmpresaGrupo(AKey: Word);
begin
  with TViewCadTabEmpresa(FView) do
  begin
    MyDialog(dbeditID_EMPRESA_GRUPO,editEMPRESA_GRUPO,AKey).EmpresaGrupo;
  end;
end;

procedure TControllerViewEmpresa.BrowseDialogEstado(AKey: Word);
begin

end;

procedure TControllerViewEmpresa.BrowseDialogPais(AKey: Word);
begin

end;

constructor TControllerViewEmpresa.Create(AView: TForm);
begin
  FView := AView;
end;

destructor TControllerViewEmpresa.Destroy;
begin

  inherited;
end;

procedure TControllerViewEmpresa.DoGetValue(Sender: TObject);
begin
  case IndexStr(ExtractName(TComponent(Sender)),_ComponentName) of
    0: GetValueEmpresaGrupo;
    1: GetValueCidade;
    2: GetValueEstado;
    3: GetValuePais;
  end;
end;

procedure TControllerViewEmpresa.GetValueCidade;
begin
  with TViewCadTabEmpresa(FView) do
  begin
    if MyGetValue(dbeditID_CIDADE,editCIDADE).Cidade then
      labelStbarCadastro.Caption := '';
  end;
end;

procedure TControllerViewEmpresa.GetValueEmpresaGrupo;
begin
  with TViewCadTabEmpresa(FView) do
  begin
    if MyGetValue(dbeditID_EMPRESA_GRUPO,editEMPRESA_GRUPO).EmpresaGrupo then
      labelStbarCadastro.Caption := '';
  end;
end;

procedure TControllerViewEmpresa.GetValueEstado;
begin
  with TViewCadTabEmpresa(FView) do
  begin
    if MyGetValue(dbeditID_ESTADO,editESTADO).Estado then
      labelStbarCadastro.Caption := '';
  end;
end;

procedure TControllerViewEmpresa.GetValuePais;
begin
  with TViewCadTabEmpresa(FView) do
  begin
    if MyGetValue(dbeditID_PAIS,editPAIS).Pais then
      labelStbarCadastro.Caption := '';
  end;
end;

procedure TControllerViewEmpresa.LoadValues;
begin
  GetValueCidade;
  GetValueEmpresaGrupo;
  GetValueEstado;
  GetValuePais;
  with TViewCadTabEmpresa(FView) do
  begin
//    TelefoneMaskEdit(dbeditTEL1_NUM);
//    TelefoneMaskEdit(dbeditTEL2_NUM);
//    TelefoneMaskEdit(dbeditTEL3_NUM);
  end;
end;

class function TControllerViewEmpresa.New(AView: TForm) : iControllerViewEmpresa;
begin
  Result := Self.Create(AView);
end;

procedure TControllerViewEmpresa.OnKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case IndexStr(ExtractName(TComponent(Sender)),_ComponentName) of
    0: OnKeyDownEmpresaGrupo(Sender,Key,Shift);
    1: OnKeyDownCidade(Sender,Key,Shift);
    2: OnKeyDownEstado(Sender,Key,Shift);
    3: OnKeyDownPais(Sender,Key,Shift);
  end;
end;

procedure TControllerViewEmpresa.OnKeyDownCidade(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

end;

procedure TControllerViewEmpresa.OnKeyDownEmpresaGrupo(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_F9: BrowseDialogEmpresaGrupo(Key);
    VK_F11: OpenCadEmpresaGrupo(asInsert);
    VK_F12: OpenCadEmpresaGrupo(asEdit);
  end;
end;

procedure TControllerViewEmpresa.OnKeyDownEstado(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

end;

procedure TControllerViewEmpresa.OnKeyDownPais(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

end;

procedure TControllerViewEmpresa.OpenCadCidade(ActionState: TActionState);
begin

end;

procedure TControllerViewEmpresa.OpenCadEmpresaGrupo(ActionState: TActionState);
begin

end;

procedure TControllerViewEmpresa.OpenCadEstado(ActionState: TActionState);
begin

end;

procedure TControllerViewEmpresa.OpenCadPais(ActionState: TActionState);
begin

end;

procedure TControllerViewEmpresa.TelefoneMaskEdit(Sender: TObject);
begin
//  case IndexStr(Sender.ClassName,['TDBEdit','TMaskEdit']) of
//    0: with TDBEdit(Sender) do Field.EditMask := MaskEdit.Phone(Field.AsString.Length);
//    1: with TMaskEdit(Sender) do EditMask := MaskEdit.Phone(Length(Text));
//  end;
end;

end.
