unit Model.Entidade.EmpresaGrupo;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entidades
  Entidade.EmpresaGrupo,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelEmpresaGrupo = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableEMPRESA_GRUPO: TDataSet;
  public
  { Public declarations }
    // Entidades;
    FEMPRESA_GRUPO: IContainerDataSet<TEMPRESA_GRUPO>;
    //
    constructor Create(AConnection: IDBConnection);
    destructor Destroy; override;
    class function New(AConnection: IDBConnection) : iModelEntidade;
  { declarations of iModelEntidade }
    function ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
    function DataSet: TDataSet;
    function Field_DisplayFormat(AColumnName: string): string;
    function Field_ID: string;
    function Field_MaskEdit(AColumnName: string): string;
    function Field_Name: string;
    function SetValueId(AValueId: string): Boolean;
    function Table_Name: string;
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
  Conexao.ORMBr.Connection,
  Conexao.ORMBr.Container,
  Model.Entidade.Mapping,
  System.MyUtils,
  System.SysUtils,
  Tools4D,
  Tools4D.Router,
  Tools4D.Router.Conexao;

{ TModelEmpresaGrupo }

procedure TModelEmpresaGrupo.Append;
begin
  FTableEMPRESA_GRUPO.DisableControls;
  try
    FEMPRESA_GRUPO.Close;
    FEMPRESA_GRUPO.Append;
  finally
    FTableEMPRESA_GRUPO.EnableControls;
  end;
end;

function TModelEmpresaGrupo.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    FEMPRESA_GRUPO.Post;
    FEMPRESA_GRUPO.ApplyUpdates(MaxErros);
    if CommitAfterUpdate then
      FConnection.Commit;
    Result := True;
  except
    on e:Exception do
    begin
      FConnection.Rollback;
      MyMessage.Exception(e,Self.UnitName,'ApplyUpdates');
    end;
  end;
end;

procedure TModelEmpresaGrupo.Cancel;
begin
  FEMPRESA_GRUPO.Cancel;
end;

procedure TModelEmpresaGrupo.Close;
begin
  FEMPRESA_GRUPO.Close;
end;

constructor TModelEmpresaGrupo.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableEMPRESA_GRUPO := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FEMPRESA_GRUPO := TConexaoORMBrContainer<TEMPRESA_GRUPO>.Create(FConnection,FTableEMPRESA_GRUPO);
end;

function TModelEmpresaGrupo.DataSet: TDataSet;
begin
  Result := FEMPRESA_GRUPO.DataSet;
end;

procedure TModelEmpresaGrupo.Delete;
begin
  FEMPRESA_GRUPO.Delete;
end;

destructor TModelEmpresaGrupo.Destroy;
begin
  if Assigned(FTableEMPRESA_GRUPO) then
    FTableEMPRESA_GRUPO.Free;

  inherited;
end;

procedure TModelEmpresaGrupo.Edit;
begin
  FEMPRESA_GRUPO.Edit;
end;

function TModelEmpresaGrupo.Field_DisplayFormat(AColumnName: string): string;
begin
  Result := TModelEntidadeMapping.New(TEMPRESA_GRUPO).DisplayFormat(AColumnName);
end;

function TModelEmpresaGrupo.Field_ID: string;
begin
  Result := TModelEntidadeMapping.New(TEMPRESA_GRUPO).PrimaryKey;
end;

function TModelEmpresaGrupo.Field_MaskEdit(AColumnName: string): string;
begin
  Result := TModelEntidadeMapping.New(TEMPRESA_GRUPO).MaskEdit(AColumnName);
end;

function TModelEmpresaGrupo.Field_Name: string;
begin
  Result := TModelEntidadeMapping.New(TEMPRESA_GRUPO).ColumnName;
end;

class function TModelEmpresaGrupo.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelEmpresaGrupo.Open(AValue: string);
begin
  FEMPRESA_GRUPO.Open(AValue);
end;

procedure TModelEmpresaGrupo.OpenWhere(const AWhere, AOrderBy: string);
begin
  FEMPRESA_GRUPO.OpenWhere(AWhere,AOrderBy);
end;

function TModelEmpresaGrupo.SetValueId(AValueId: string): Boolean;
begin
  Result := False;
  try
    if AValueId = '' then
    begin
      MyMessage.Atencao('Definir código','O código do cadastro não foi definido.');
      Exit;
    end;
    FTableEMPRESA_GRUPO.FieldByName(Field_ID).AsString := AValueId;
    Result := True;
  except
  end;
end;

function TModelEmpresaGrupo.Table_Name: string;
begin
  Result := TModelEntidadeMapping.New(TEMPRESA_GRUPO).TableName;
end;

end.
