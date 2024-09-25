unit Controller.Cad.EmpresaGrupo;

interface

uses
  Controller.Interfaces,
  Data.DB;

type
  TControllerCadEmpresaGrupo = class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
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
  System.SysUtils;

{ TControllerCadEmpresaGrupo }

constructor TControllerCadEmpresaGrupo.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

destructor TControllerCadEmpresaGrupo.Destroy;
begin

  inherited;
end;

function TControllerCadEmpresaGrupo.LoadValues: iControllerCad;
begin
  Result := Self;
end;

class function TControllerCadEmpresaGrupo.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

procedure TControllerCadEmpresaGrupo.SetDefaultValues;
begin
  try
    if not TControllerCadComum.New.InEditMode(FDataSet) then
      Exit;
    with FDataSet do
    begin

    end;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

procedure TControllerCadEmpresaGrupo.SetFieldEvents;
begin
  try
    if not TControllerCadComum.New.InEditMode(FDataSet) then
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
