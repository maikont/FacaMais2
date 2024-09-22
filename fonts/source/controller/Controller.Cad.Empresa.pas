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
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function LoadValues: iControllerCad;
    procedure SetFieldEvents;
  protected
  { Protected declarations }
  end;

implementation

uses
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

function TControllerCadEmpresa.LoadValues: iControllerCad;
begin
  Result := Self;
  if FDataSet.RecordCount = 0 then
    Exit;
end;

class function TControllerCadEmpresa.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

procedure TControllerCadEmpresa.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin

    end;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

end.
