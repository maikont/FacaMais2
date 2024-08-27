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
    procedure SetDefaultValues;
  public
  { Public declarations }
    // Entidades;
    FEMPRESA_GRUPO: IContainerDataSet<TEMPRESA_GRUPO>;
    //
    constructor Create;
    destructor Destroy; override;
    class function New : iModelEntidade;
  { declarations of iModelEntidade }
    function ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
    function DataSet: TDataSet;
    function Field_ID: string;
    function Field_Name: string;
    function TableName: string;
    procedure Append;
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Open(AValue: string='');
    procedure OpenWhere(const AWhere: string; const AOrderBy: string='');
  protected
  { Protected declarations }
  end;

implementation

uses
  // OrmBr
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes,
  dbcbr.mapping.explorer,
  //
  Conexao.ORMBr.Connection,
  Conexao.ORMBr.Container,
  Model.Connection,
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
    SetDefaultValues;
  finally
    FTableEMPRESA_GRUPO.EnableControls;
  end;
end;

function TModelEmpresaGrupo.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    FEMPRESA_GRUPO.ApplyUpdates(MaxErros);
    FConnection.Commit;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'ApplyUpdates');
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

constructor TModelEmpresaGrupo.Create;
begin
  FConnection := TConexaoORMBrConnection.New(modelConnection.FConnMain).DBConnection;
  //Entidade.Pessoa;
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

function TModelEmpresaGrupo.Field_ID: string;
var
  LPK_Mapping: TPrimaryKeyMapping;
  i: Integer;
begin
  Result := '';
  LPK_Mapping := TMappingExplorer.GetMappingPrimaryKey(TEMPRESA_GRUPO);
  if LPK_Mapping <> nil then
  begin
    for i := 0 to Pred(LPK_Mapping.Columns.Count) do
      Result := IIf(i=0,LPK_Mapping.Columns[i],Concat(Result,',',LPK_Mapping.Columns[i]));
  end;
end;

function TModelEmpresaGrupo.Field_Name: string;
var
  LColumnList: TColumnMappingList;
  i: Integer;
begin
  Result := '';
  LColumnList := TMappingExplorer.GetMappingColumn(TEMPRESA_GRUPO);
  if LColumnList <> nil then
  begin
    for i := 0 to Pred(LColumnList.Count) do
      if FindStr(LColumnList[i].ColumnName,_ColumnsName) then
        Result := IIf(i=0,LColumnList[i].ColumnName,Concat(Result,',',LColumnList[i].ColumnName));
  end;
end;

class function TModelEmpresaGrupo.New: iModelEntidade;
begin
  Result := Self.Create;
end;

procedure TModelEmpresaGrupo.Open(AValue: string);
begin
  FEMPRESA_GRUPO.Open(AValue);
end;

procedure TModelEmpresaGrupo.OpenWhere(const AWhere, AOrderBy: string);
begin
  FEMPRESA_GRUPO.OpenWhere(AWhere,AOrderBy);
end;

procedure TModelEmpresaGrupo.SetDefaultValues;
begin
  if not DataBase.InEditModes(FTableEMPRESA_GRUPO) then
    Exit;
  with FTableEMPRESA_GRUPO do
  begin
    FieldByName('INATIVO').AsString := 'N';
  end;
end;

function TModelEmpresaGrupo.TableName: string;
var
  LTableMapping: TTableMapping;
begin
  Result := '';
  LTableMapping := TMappingExplorer.GetMappingTable(TEMPRESA_GRUPO);
  if LTableMapping <> nil then
    Result := LTableMapping.Name;
end;

end.
