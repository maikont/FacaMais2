unit Controller.Search.Pessoa;

interface

uses
  Search.Attributes,
  Search.Utils;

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
    function Table: TSTable;
  end;

  TSearchPessoa = class(TInterfacedObject, iSearchPessoa)
  private
  { Private declarations }
    FTable: TSTable;
    FRelacionamento: TRelacionamento;
    function ColumnRelacionamento: string;
    procedure CreateTable;
  public
  { Public declarations }
    constructor Create(ARelacionamento:TRelacionamento);
    destructor Destroy; override;
    class function New(ARelacionamento:TRelacionamento): iSearchPessoa;
  { declarations of iSearchPessoa }
    function Table: TSTable;
  protected
  { Protected declarations }
  end;

implementation

uses
  Search.Types;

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
  FTable := TSTable.Create;
  FTable.Name := 'PESSOA';
  FTable.KeyField := '';
  {Columns}
  if AddSrField(FTable,c) then
  begin
    FTable.Columns[c].DisplayName := 'Código';
    FTable.Columns[c].Name := 'ID';
    FTable.Columns[c].ResultType := rtCode;
    FTable.Columns[c].Width := 50;
  end;
  if AddSrField(FTable,c) then
  begin
    FTable.Columns[c].DisplayName := 'Nome';
    FTable.Columns[c].Name := 'RAZAO_SOCIAL';
    FTable.Columns[c].OrderBy := True;
    FTable.Columns[c].SearchBy := True;
    FTable.Columns[c].Width := 0;
  end;
  if AddSrField(FTable,c) then
  begin
    FTable.Columns[c].DisplayName := 'Fantasia';
    FTable.Columns[c].Name := 'FANTASIA';
    FTable.Columns[c].OrderBy := True;
    FTable.Columns[c].ResultType := rtDescription;
    FTable.Columns[c].SearchBy := True;
    FTable.Columns[c].Width := 250;
  end;
  {JoinColumns}
  if AddSrJoin(FTable,j) then
  begin
    FTable.JoinColumns[j].JoinType := jtLeft;
    FTable.JoinColumns[j].JoinTable := 'CIDADE';
    FTable.JoinColumns[j].JoinColumn := 'ID_CIDADE';
    FTable.JoinColumns[j].RefColumn := 'ID_CIDADE';
    if AddSrJoinField(FTable.JoinColumns[j],c) then
    begin
      FTable.JoinColumns[j].SelectColumns[c].DisplayName := 'Cidade';
      FTable.JoinColumns[j].SelectColumns[c].Name := 'NOME';
      FTable.JoinColumns[j].SelectColumns[c].NameAlias := 'CIDADE';
      FTable.JoinColumns[j].SelectColumns[c].SearchBy := True;
      FTable.JoinColumns[j].SelectColumns[c].Visible := True;
      FTable.JoinColumns[j].SelectColumns[c].Width := 200;
    end;
  end;
  {Where}
  if AddSrWhereFilter(FTable,w) then
  begin
    FTable.Where[w].Aggregate := waAnd;
    FTable.Where[w].Condiction := wcEqual;
    FTable.Where[w].FromTableName := FTable.Name;
    FTable.Where[w].FromColumnName := ColumnRelacionamento;;
    FTable.Where[w].FromValue := 'S';
    FTable.Where[w].ValueAs := asString;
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

function TSearchPessoa.Table: TSTable;
begin
  Result := FTable;
end;

end.
