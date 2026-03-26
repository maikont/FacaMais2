unit Model.Entidade.CadEmpresaGrupo;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entities
  Entidade.CadEmpresaGrupo,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelCadEmpresaGrupo = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableCADEMPRESAGRUPO: TDataSet;
  public
  { Public declarations }
    // Entities
    FCADEMPRESAGRUPO: IContainerDataSet<TCAD_EMPRESA_GRUPO>;
    //
    constructor Create(AConnection: IDBConnection);
    destructor Destroy; override;
    class function New(AConnection: IDBConnection) : iModelEntidade;
  { declarations of iModelEntidade }
    function ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
    function DataSet: TDataSet;
    function SetValueId(AColumnName, AValue: string): Boolean;
    function EntityClass: TClass;
    procedure Append;
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Edit;
    procedure Open(AValue: string='');
    procedure OpenWhere(const AWhere: string; const AOrderBy: string='');
  protected
  { Protected declarations }
  end;

implementation

uses
  App.Manager,
  System.SysUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.NodusDB.ORMBr.Container;

{ TModelCadEmpresaGrupo }

procedure TModelCadEmpresaGrupo.Append;
begin
  FTableCADEMPRESAGRUPO.DisableControls;
  try
    FCADEMPRESAGRUPO.Close;
    FCADEMPRESAGRUPO.Append;
  finally
    FTableCADEMPRESAGRUPO.EnableControls;
  end;
end;

function TModelCadEmpresaGrupo.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if UNodusDB.Manager.DataSet(DataSet).InEditModes then
      FCADEMPRESAGRUPO.Post;
    FCADEMPRESAGRUPO.ApplyUpdates(MaxErros);
    if CommitAfterUpdate then
      FConnection.Commit;
    Result := True;
  except
    on e:Exception do
    begin
      FConnection.Rollback;
      Manager.NewMessage.Exception(e,Self.UnitName,'ApplyUpdates');
    end;
  end;
end;

procedure TModelCadEmpresaGrupo.Cancel;
begin
  FCADEMPRESAGRUPO.Cancel;
end;

procedure TModelCadEmpresaGrupo.Close;
begin
  FCADEMPRESAGRUPO.Close;
end;

constructor TModelCadEmpresaGrupo.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableCADEMPRESAGRUPO := UNodusDB.Factory.DataSet.MemTable.AsDataSet;
  FCADEMPRESAGRUPO := TUNodusDBORMBrContainer<TCAD_EMPRESA_GRUPO>.Create(FConnection,FTableCADEMPRESAGRUPO);
end;

function TModelCadEmpresaGrupo.DataSet: TDataSet;
begin
  Result := FCADEMPRESAGRUPO.DataSet;
end;

procedure TModelCadEmpresaGrupo.Delete;
begin
  FCADEMPRESAGRUPO.Delete;
end;

destructor TModelCadEmpresaGrupo.Destroy;
begin
  if Assigned(FTableCADEMPRESAGRUPO) then
    FTableCADEMPRESAGRUPO.Free;

  inherited;
end;

procedure TModelCadEmpresaGrupo.Edit;
begin
  FCADEMPRESAGRUPO.Edit;
end;

function TModelCadEmpresaGrupo.EntityClass: TClass;
begin
  Result := TCAD_EMPRESA_GRUPO;
end;

class function TModelCadEmpresaGrupo.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelCadEmpresaGrupo.Open(AValue: string);
begin
  if AValue='' then FCADEMPRESAGRUPO.Open
  else FCADEMPRESAGRUPO.Open(AValue);
end;

procedure TModelCadEmpresaGrupo.OpenWhere(const AWhere, AOrderBy: string);
begin
  if AWhere<>'' then FCADEMPRESAGRUPO.OpenWhere(AWhere,AOrderBy);
end;

function TModelCadEmpresaGrupo.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName='') or (AValue='') then
    begin
      Manager.NewMessage.Warning('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableCADEMPRESAGRUPO.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      Manager.NewMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
