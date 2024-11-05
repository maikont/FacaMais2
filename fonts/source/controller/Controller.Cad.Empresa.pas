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
    procedure IdCidadeChange(Sender: TField);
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

procedure TControllerCadEmpresa.IdCidadeChange(Sender: TField);
begin
  with FDataSet do
  begin
    if Sender.AsString <> '' then
    begin
      FieldByName('ID_ESTADO').AsString := MySelect('ID_ESTADO','CIDADE','ID_CIDADE = '+Sender.AsString);
      FieldByName('ID_PAIS').AsString := MySelect('ID_PAIS','CIDADE','ID_CIDADE = '+Sender.AsString);;
    end
    else
    begin
      FieldByName('ID_ESTADO').Clear;
      FieldByName('ID_PAIS').Clear;
    end;
  end;
end;

procedure TControllerCadEmpresa.LoadValues(AView: TForm);
begin
  with FDataSet do
  begin
    if RecordCount = 0 then Exit;
    MyGetValue(FieldByName('ID_CIDADE'),AView.FindComponent('editCIDADE')).Cidade;
    MyGetValue(FieldByName('ID_EMPRESA_GRUPO'),AView.FindComponent('editEMPRESA_GRUPO')).EmpresaGrupo;
    MyGetValue(FieldByName('ID_ESTADO'),AView.FindComponent('editESTADO')).Estado;
    MyGetValue(FieldByName('ID_PAIS'),AView.FindComponent('editPAIS')).Pais;
  end;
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
      FieldByName('TEL1_ROT').AsString := 'Telefone.1';
      FieldByName('TEL2_ROT').AsString := 'Telefone.2';
      FieldByName('TEL3_ROT').AsString := 'Telefone.3';
    end;
  except
    on e:Exception do MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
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
      FieldByName('ID_CIDADE').OnChange := IdCidadeChange;
    end;
  except
    on e:Exception do MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

end.
