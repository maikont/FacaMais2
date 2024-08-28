unit Controller.Form.EmpresaGrupo;

interface

uses
  Controller.Interfaces,
  Data.DB;

type
  TControllerFormEmpresaGrupo = class(TInterfacedObject, iControllerForm)
  private
  { Private declarations }
    FDataSet: TDataSet;
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerForm;
  { declarations of iControllerForm }
    function LoadValues: iControllerForm;
    procedure SetFieldEvents;
  protected
  { Protected declarations }
  end;

implementation

uses
  System.MyUtils,
  System.SysUtils;

{ TControllerFormEmpresaGrupo }

constructor TControllerFormEmpresaGrupo.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

destructor TControllerFormEmpresaGrupo.Destroy;
begin

  inherited;
end;

function TControllerFormEmpresaGrupo.LoadValues: iControllerForm;
begin
  Result := Self;
end;

class function TControllerFormEmpresaGrupo.New(ADataSet: TDataSet) : iControllerForm;
begin
  Result := Self.Create(ADataSet);
end;

procedure TControllerFormEmpresaGrupo.SetFieldEvents;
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
