unit Controller.Cad.Empresa;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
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
    //destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function USBrowser: TUSBrowser;
    procedure LoadValues(AView: TForm);
    procedure SetDefaultValues;
    procedure SetFieldEvents;
  end;

implementation

uses
  App.Manager,
  Controller.Cad.Comum,
  System.SysUtils,
  Unitool.Base;

{ TControllerCadEmpresa }

constructor TControllerCadEmpresa.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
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
      FieldByName('ID_ESTADO').AsString := Manager.Select('CIDADE','ID_ESTADO','ID_CIDADE = '+Sender.AsString);
      FieldByName('ID_PAIS').AsString := Manager.Select('CIDADE','ID_PAIS','ID_CIDADE = '+Sender.AsString);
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
    if RecordCount > 0 then
    begin
      Manager.NewGetValue(FieldByName('ID_EMPRESA_GRUPO'),AView.FindComponent('editEMPRESA_GRUPO')).EmpresaGrupo;
      Manager.NewGetValue(FieldByName('ID_CIDADE'),AView.FindComponent('editCIDADE')).Cidade;
    end
    else
    begin
      ClearValue(FindComponent('editEMPRESA_GRUPO'));
      ClearValue(FindComponent('editCIDADE'));
    end;
  end;
end;

class function TControllerCadEmpresa.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadEmpresa.USBrowser: TUSBrowser;
begin
  Result := Manager.NewBrowserTable.Empresa;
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
    on e:Exception do Manager.NewMessage.Exception(e,Self.UnitName,'SetFieldEvents');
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
    on e:Exception do Manager.NewMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

end.
