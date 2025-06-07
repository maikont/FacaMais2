unit Controller.Search.Pessoa;

interface

uses
  Unitool.Search.Attributes,
  Unitool.Search.Utils;

type
  TRelacionamento = (
    reEmpGrupo,
    reCliente,
    reFornecedor,
    reTransportadora,
    reRepresentante,
    reColaborador
  );

  iSearchPessoa = interface
  ['{898BBB71-2CE8-4BD5-9FB2-AE52DD166285}']
    function Table: TUSTable;
  end;

  TSearchPessoa = class(TInterfacedObject, iSearchPessoa)
  private
  { Private declarations }
    FUSTable: TUSTable;
    FRelacionamento: TRelacionamento;
    function ColumnRelacionamento: string;
    procedure CreateTable;
  public
  { Public declarations }
    constructor Create(ARelacionamento:TRelacionamento);
    destructor Destroy; override;
    class function New(ARelacionamento:TRelacionamento): iSearchPessoa;
  { declarations of iSearchPessoa }
    function Table: TUSTable;
  protected
  { Protected declarations }
  end;

implementation

uses
  Unitool.Search.Types;

{ iSearchPessoa }

constructor TSearchPessoa.Create(ARelacionamento:TRelacionamento);
begin
  FRelacionamento := ARelacionamento;
  CreateTable;
end;

procedure TSearchPessoa.CreateTable;
var
  c: Integer; {column}
  j: Integer; {join column}
  w: Integer; {where filter}
  WhereColumn: string;
  WhereValue: string;
begin
  FUSTable := TUSTable.Create;
  FUSTable.Name := 'PESSOA';
  FUSTable.KeyField := '';
  {Columns}
  if AddSrField(FUSTable,c) then
  begin
    FUSTable.Columns[c].DisplayName := 'Código';
    FUSTable.Columns[c].Name := 'ID';
    FUSTable.Columns[c].ResultType := rtCode;
    FUSTable.Columns[c].Width := 50;
  end;
  if AddSrField(FUSTable,c) then
  begin
    FUSTable.Columns[c].DisplayName := 'Nome';
    FUSTable.Columns[c].Name := 'RAZAO_SOCIAL';
    FUSTable.Columns[c].OrderBy := True;
    FUSTable.Columns[c].SearchBy := True;
    FUSTable.Columns[c].Width := 0;
  end;
  if AddSrField(FUSTable,c) then
  begin
    FUSTable.Columns[c].DisplayName := 'Fantasia';
    FUSTable.Columns[c].Name := 'FANTASIA';
    FUSTable.Columns[c].OrderBy := True;
    FUSTable.Columns[c].ResultType := rtDescription;
    FUSTable.Columns[c].SearchBy := True;
    FUSTable.Columns[c].Width := 250;
  end;
  {JoinColumns}
  if AddSrJoin(FUSTable,j) then
  begin
    FUSTable.JoinColumns[j].JoinType := jtLeft;
    FUSTable.JoinColumns[j].JoinTable := 'CIDADE';
    FUSTable.JoinColumns[j].JoinColumn := 'ID_CIDADE';
    FUSTable.JoinColumns[j].RefColumn := 'ID_CIDADE';
    if AddSrJoinField(FUSTable.JoinColumns[j],c) then
    begin
      FUSTable.JoinColumns[j].SelectColumns[c].DisplayName := 'Cidade';
      FUSTable.JoinColumns[j].SelectColumns[c].Name := 'NOME';
      FUSTable.JoinColumns[j].SelectColumns[c].NameAlias := 'CIDADE';
      FUSTable.JoinColumns[j].SelectColumns[c].SearchBy := True;
      FUSTable.JoinColumns[j].SelectColumns[c].Visible := True;
      FUSTable.JoinColumns[j].SelectColumns[c].Width := 200;
    end;
  end;
  {Where}
  if AddSrWhereFilter(FUSTable,w) then
  begin
    FUSTable.Where[w].Aggregate := waAnd;
    FUSTable.Where[w].Condiction := wcEqual;
    FUSTable.Where[w].FromTableName := FUSTable.Name;
    FUSTable.Where[w].FromColumnName := ColumnRelacionamento;;
    FUSTable.Where[w].FromValue := 'S';
    FUSTable.Where[w].ValueAs := asString;
  end;
end;

destructor TSearchPessoa.Destroy;
begin

  inherited;
end;

class function TSearchPessoa.New(ARelacionamento:TRelacionamento): iSearchPessoa;
begin
  Result := Self.Create(ARelacionamento);
end;

function TSearchPessoa.ColumnRelacionamento: string;
begin
  case FRelacionamento of
    reEmpGrupo: Result := 'EMPRESA_GRUPO';
    reCliente: Result := 'CLIENTE';
    reFornecedor: Result := 'FORNECEDOR';
    reTransportadora: Result := 'TRANSPORTADORA';
    reRepresentante: Result := 'REPRESENTANTE';
    reColaborador: Result := 'COLABORADOR';
  else
    Result := '';
  end;
end;

function TSearchPessoa.Table: TUSTable;
begin
  Result := FUSTable;
end;

end.
