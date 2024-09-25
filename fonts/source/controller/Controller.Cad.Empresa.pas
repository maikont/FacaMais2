unit Controller.Cad.Empresa;

interface

uses
  Controller.Interfaces,
  Data.DB,
  View.CadTab.Empresa;

type
  TControllerCadEmpresa = class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
    FView: TViewCadTabEmpresa;
    procedure EnquadramentoGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    procedure EnquadramentoSetText(Sender: TField; const Text: string);
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function LoadValues: iControllerCad;
    procedure SetDefaultValues;
    procedure SetFieldEvents;
  protected
  { Protected declarations }
  end;

implementation

uses
  Controller.Cad.Comum,
  System.MyUtils,
  System.SysUtils,
  Tools4D.Router;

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

function TControllerCadEmpresa.LoadValues: iControllerCad;
begin
  Result := Self;
  if (not TControllerCadComum.New.InEditMode(FDataSet)) or (FDataSet.RecordCount = 0) then
    Exit;
end;

class function TControllerCadEmpresa.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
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

end.
