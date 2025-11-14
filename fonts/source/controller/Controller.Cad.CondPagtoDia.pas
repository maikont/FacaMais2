unit Controller.Cad.CondPagtoDia;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  TControllerCadCondPagtoDia= class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    //destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function USBrowse: TUSBrowse;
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

function TControllerCadCondPagtoDia.USBrowse: TUSBrowse;
begin
//todo: Implementar classe TUSBrowse CondPagtoDia;
//  Result := THUBrowser.New.CondPagtoDia;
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
    on e:Exception do HMessage.Exception.Exception(e,'SetDefaultValues',Self.UnitName);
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
    on e:Exception do HMessage.Exception.Exception(e,'SetFieldEvents',Self.UnitName);
  end;
end;

end.
