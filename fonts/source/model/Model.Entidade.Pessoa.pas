unit Model.Entidade.Pessoa;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entidades
  Entidade.Pessoa,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelEntidadePessoa = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTablePESSOA: TDataSet;
  public
  { Public declarations }
    // Entidades;
    FPESSOA: IContainerDataSet<TPESSOA>;
    //
    constructor Create;
    destructor Destroy; override;
    class function New : iModelEntidade;
  { declarations of iModelEntidade }
    function DataSet: TDataSet;
    function Field_ID: string;
    function Field_Name: string;
    function TableName: string;
    procedure Append;
    procedure ApplyUpdates(MaxErros: Integer = 0);
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Open(AValue: string = '');
    procedure OpenWhere(const AWhere: string; const AOrderBy: string = '');
  protected
  { Protected declarations }
  end;

implementation

uses
  Conexao.ORMBr.Connection,
  Conexao.ORMBr.Container,
  Model.Connection,
  Tools4D,
  Tools4D.Router,
  Tools4D.Router.Conexao,
  dbcbr.mapping.explorer,
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes;

{ TModelEntidadePessoa }

procedure TModelEntidadePessoa.Append;
begin
  FPESSOA.Append;
end;

procedure TModelEntidadePessoa.ApplyUpdates(MaxErros: Integer);
begin
  FPESSOA.ApplyUpdates(MaxErros);
end;

procedure TModelEntidadePessoa.Cancel;
begin
  FPESSOA.Cancel;
end;

procedure TModelEntidadePessoa.Close;
begin
  FPESSOA.Close;
end;

constructor TModelEntidadePessoa.Create;
begin
  FConnection := TConexaoORMBrConnection.New(modelConnection.FConnMain).DBConnection;
  //Entidade.Pessoa;
  FTablePESSOA := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FPESSOA := TConexaoORMBrContainer<TPESSOA>.Create(FConnection,FTablePESSOA);
end;

function TModelEntidadePessoa.DataSet: TDataSet;
begin
  Result := FPESSOA.DataSet;
end;

procedure TModelEntidadePessoa.Delete;
begin
  FPESSOA.Delete;
end;

destructor TModelEntidadePessoa.Destroy;
begin
  if Assigned(FTablePESSOA) then
    FTablePESSOA.Free;

  inherited;
end;

function TModelEntidadePessoa.Field_ID: string;
var
  LPK_Mapping: TPrimaryKeyMapping;
  i: Integer;
begin
  Result := '';
  LPK_Mapping := TMappingExplorer.GetMappingPrimaryKey(TPESSOA);
  if LPK_Mapping <> nil then
  begin
    for i := 0 to Pred(LPK_Mapping.Columns.Count) do
      Result := IIf(i=0,LPK_Mapping.Columns[i],Concat(Result,',',LPK_Mapping.Columns[i]));
  end;
end;

function TModelEntidadePessoa.Field_Name: string;
var
  LColumnList: TColumnMappingList;
  i: Integer;
begin
  Result := '';
  LColumnList := TMappingExplorer.GetMappingColumn(TPESSOA);
  if LColumnList <> nil then
  begin
    for i := 0 to Pred(LColumnList.Count) do
      if FindStr(LColumnList[i].ColumnName,_ColumnsName) then
        Result := IIf(i=0,LColumnList[i].ColumnName,Concat(Result,',',LColumnList[i].ColumnName));
  end;
end;

class function TModelEntidadePessoa.New: iModelEntidade;
begin
  Result := Self.Create;
end;

procedure TModelEntidadePessoa.Open(AValue: string);
begin
  FPESSOA.Open(AValue);
end;

procedure TModelEntidadePessoa.OpenWhere(const AWhere, AOrderBy: string);
begin
  FPESSOA.OpenWhere(AWhere,AOrderBy);
end;

function TModelEntidadePessoa.TableName: string;
var
  LTableMapping: TTableMapping;
begin
  Result := '';
  LTableMapping := TMappingExplorer.GetMappingTable(TPESSOA);
  if LTableMapping <> nil then
    Result := LTableMapping.Name;
end;

end.
