unit Controller.Tab.Estado;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  TControllerCadEstado= class(TInterfacedObject, iControllerCad)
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
  Unitool.Base;

{ TControllerCadCidade }

constructor TControllerCadEstado.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

procedure TControllerCadEstado.LoadValues(AView: TForm);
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

class function TControllerCadEstado.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadEstado.USBrowser: TUSBrowser;
begin
  Result := Manager.NewBrowserTable.Estado;
end;

procedure TControllerCadEstado.SetDefaultValues;
begin
  try
    if not TControllerCadComum.New.InEditMode(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('INATIVO').AsString := 'N';
    end;
  except
    on e:Exception do Manager.NewMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

procedure TControllerCadEstado.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin

    end;
  except
    on e:Exception do Manager.NewMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

end.
