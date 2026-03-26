unit Controller.CadEmpresaGrupo;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  TControllerCadEmpresaGrupo= class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function Browser: TUSBrowser;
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

constructor TControllerCadEmpresaGrupo.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

destructor TControllerCadEmpresaGrupo.Destroy;
begin

  inherited;
end;

procedure TControllerCadEmpresaGrupo.LoadValues(AView: TForm);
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

class function TControllerCadEmpresaGrupo.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadEmpresaGrupo.Browser: TUSBrowser;
begin
//todo: Implementar classe TUSBrowser CadEmpresaGrupo;
//  Result := Manager.NewBrowser.CadEmpresaGrupo;
end;

procedure TControllerCadEmpresaGrupo.SetDefaultValues;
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

procedure TControllerCadEmpresaGrupo.SetFieldEvents;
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
