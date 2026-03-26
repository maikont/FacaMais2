unit Controller.Cad.EmpresaGrupo;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  TControllerCadEmpresaGrupo = class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    //destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function Browser: TUSBrowser;
    procedure LoadValues(AView: TForm);
    procedure SetDefaultValues;
    procedure SetFieldEvents;
  protected
  { Protected declarations }
  end;

implementation

uses
  App.Manager,
  Controller.Cad.Comum,
  System.SysUtils;

{ TControllerCadEmpresaGrupo }

constructor TControllerCadEmpresaGrupo.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

procedure TControllerCadEmpresaGrupo.LoadValues(AView: TForm);
begin

end;

class function TControllerCadEmpresaGrupo.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadEmpresaGrupo.USBrowser: TUSBrowser;
begin
  Result := Manager.NewBrowserTable.EmpresaGrupo;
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
      Manager.NewMessage.Exception(e,Self.UnitName,'SetFieldEvents');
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
      Manager.NewMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

end.
