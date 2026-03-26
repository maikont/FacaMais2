unit Controller.Tab.Cidade;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  TControllerCadCidade = class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
    function GetEstadoPais: string;
    procedure IdEstadoChange(Sender: TField);
    procedure NomeChange(Sender: TField);
    procedure SetNomeCompleto;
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
  System.StrUtils,
  System.SysUtils,
  Unitool.Base,
  Unitool.Search.Types;

{ TControllerCadCidade }

constructor TControllerCadCidade.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

function TControllerCadCidade.GetEstadoPais: string;
var
  LEstado, LPais: string;
begin
  Result := '';
  LEstado := Manager.NewMessage('ESTADO','SIGLA','ID_ESTADO = '+FDataSet.FieldByName('ID_ESTADO').AsString);
  LPais := Manager.NewMessage('PAIS','ABREVIACAO','ID_PAIS = '+FDataSet.FieldByName('ID_PAIS').AsString);
  if LEstado = '' then Exit;
  Result := LEstado +IfThen(LPais<>'',' \ ' +LPais,'');
end;

procedure TControllerCadCidade.IdEstadoChange(Sender: TField);
begin
  with FDataSet do
  begin
    if Sender.AsString <> '' then
      FieldByName('ID_PAIS').AsString := Manager.Select('ESTADO','ID_PAIS','ID_ESTADO = '+Sender.AsString)
    else
      FieldByName('ID_PAIS').Clear;
  end;
  SetNomeCompleto;
end;

procedure TControllerCadCidade.LoadValues(AView: TForm);
begin
  with FDataSet do
  begin
    if RecordCount > 0 then
    begin
      Manager.NewGetValue(FieldByName('ID_ESTADO'),AView.FindComponent('editESTADO'),rtDescription).Estado;
//      HGetValue(FieldByName('ID_MICROREGIAO'),AView.FindComponent('editMICROREGIAO'),rtDescription).Estado;
    end
    else
    begin
      ClearValue(FindComponent('editESTADO'));
      ClearValue(FindComponent('editMICROREGIAO'));
    end;
  end;
end;

class function TControllerCadCidade.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

procedure TControllerCadCidade.NomeChange(Sender: TField);
begin
  SetNomeCompleto;
end;

function TControllerCadCidade.USBrowser: TUSBrowser;
begin
  Result := Manager.NewBrowserTable.Cidade;
end;

procedure TControllerCadCidade.SetDefaultValues;
begin
  try
    if not TControllerCadComum.New.InEditMode(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('INATIVO').AsString := 'N';
    end;
  except
    on e:Exception do Manager.NewMessage.Exception(e,'SetDefaultValues',Self.UnitName);
  end;
end;

procedure TControllerCadCidade.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('ID_ESTADO').OnChange := IdEstadoChange;
    end;
  except
    on e:Exception do Manager.NewMessage.Exception(e,'SetFieldEvents',Self.UnitName);
  end;
end;

procedure TControllerCadCidade.SetNomeCompleto;
begin
  with FDataSet do
  begin
    FieldByName('NOME_COMPLETO').AsString := FieldByName('NOME').AsString +GetEstadoPais;
  end;
end;

end.
