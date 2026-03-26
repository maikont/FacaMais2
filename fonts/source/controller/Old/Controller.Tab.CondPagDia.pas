unit Controller.Tab.CondPagDia;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  TControllerCadCondPagtoDia = class(TInterfacedObject, iControllerCad)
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
  App.Manager,
  Controller.Cad.Comum,
  System.SysUtils,
  Unitool.Base,
  Unitool.Search.Types;

{ TControllerCadCondPagtoDia }

constructor TControllerCadCondPagtoDia.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

procedure TControllerCadCondPagtoDia.LoadValues(AView: TForm);
begin
  with FDataSet do
  begin
    if RecordCount > 0 then
    begin

    end
    else
    begin

    end;
  end;
end;

class function TControllerCadCondPagtoDia.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadCondPagtoDia.USBrowser: TUSBrowser;
begin
//todo: Implementar classe TUSBrowser CondPagtoDia;
//  Result := Manager.NewBrowserTable.CondPagDia;
end;

procedure TControllerCadCondPagtoDia.SetDefaultValues;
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

procedure TControllerCadCondPagtoDia.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin

    end;
  except
    on e:Exception do Manager.NewMessage.Exception(e,'SetFieldEvents',Self.UnitName);
  end;
end;

end.
