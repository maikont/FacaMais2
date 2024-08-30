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
    function TableName: string;
  public
  { Public declarations }
    // Entidades;
    FPESSOA: IContainerDataSet<TPESSOA>;
    //
    constructor Create;
    destructor Destroy; override;
    class function New : iModelEntidade;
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

{ TModelEntidadePessoa }

procedure TModelEntidadePessoa.Append;
begin
  FPESSOA.Append;
end;

function TModelEntidadePessoa.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    FPESSOA.ApplyUpdates(MaxErros);
    FConnection.Commit;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'ApplyUpdates');
  end;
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

procedure TModelEntidadePessoa.Edit;
begin

end;

function TModelEntidadePessoa.Field_DisplayFormat(AColumnName: string): string;
begin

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

function TModelEntidadePessoa.Field_MaskEdit(AColumnName: string): string;
begin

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

function TModelEntidadePessoa.SetValueId(AValueId: string): Boolean;
begin
  Result := False;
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

function TModelEntidadePessoa.Table_Name: string;
begin

end;

end.
