unit Controller.CadTab.EmpresaGrupo;

interface

uses
  // OrmBr
  ormbr.container.dataset.interfaces,
  //
  CadastroCNPJ.Classes.Dados,
  Controller.CadTab.Functions,
  Data.DB,
  DelphiTools.Types,
  Entidade.EmpresaGrupo;

type
  iControllerEmpresaGrupo = interface
  ['{8D9D5AD9-5157-4277-A777-F1E9B0CAF8EA}']
    procedure DefaultValues(ATable:IContainerDataSet<TEMPRESA_GRUPO>);
  end;

  TControllerEmpresaGrupo = class(TInterfacedObject, iControllerEmpresaGrupo)
  private
  { Private declarations }
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iControllerEmpresaGrupo;
  { declarations of iControllerEmpresaGrupo }
    procedure DefaultValues(ATable:IContainerDataSet<TEMPRESA_GRUPO>);
  protected
  { Protected declarations }
  end;

implementation

uses
  DelphiTools;

{ TControllerEmpresaGrupo }

constructor TControllerEmpresaGrupo.Create;
begin

end;

procedure TControllerEmpresaGrupo.DefaultValues(
  ATable: IContainerDataSet<TEMPRESA_GRUPO>);
begin
  if not ToolDB.InEditModes(ATable.DataSet) then
    Exit;
  ATable.DataSet.FieldByName('INATIVO').AsString := 'N';
end;

destructor TControllerEmpresaGrupo.Destroy;
begin

  inherited;
end;

class function TControllerEmpresaGrupo.New: iControllerEmpresaGrupo;
begin
  Result := Self.Create;
end;

end.
