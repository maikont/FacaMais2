unit Controller.Cad.CondPagto;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  TControllerCadCondPagto = class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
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
  Controller.Cad.Comum,
  Helper,
  Helper.Browser,
  Helper.Browser.Classes,
  System.SysUtils,
  Unitool.Base,
  Unitool.Search.Types;

{ TControllerCadCondPagto }

constructor TControllerCadCondPagto.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

procedure TControllerCadCondPagto.LoadValues(AView: TForm);
begin
  with FDataSet do
  begin
    if RecordCount >0 then
    begin

    end
    else
    begin

    end;
  end;
end;

class function TControllerCadCondPagto.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadCondPagto.USBrowser: TUSBrowser;
begin
  Result := THUBrowser.New.CondPagamento;
end;

procedure TControllerCadCondPagto.SetDefaultValues;
begin
  try
    if not TControllerCadComum.New.InEditMode(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('INATIVO').AsString := 'N';
      FieldByName('COMPRA').AsString := 'N';
      FieldByName('VENDA').AsString := 'N';
    end;
  except
    on e:Exception do HMessage.Exception(e,'SetDefaultValues',Self.UnitName);
  end;
end;

procedure TControllerCadCondPagto.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin

    end;
  except
    on e:Exception do HMessage.Exception(e,'SetFieldEvents',Self.UnitName);
  end;
end;

end.
