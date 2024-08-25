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
    procedure Append;
    procedure ApplyUpdates(MaxErros: Integer = 0);
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Open(AValue: string = '');
  protected
  { Protected declarations }
  end;

implementation

uses
  Conexao.ORMBr.Connection,
  Conexao.ORMBr.Container,
  Model.Connection,
  Tools4D.Router.Conexao;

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

class function TModelEntidadePessoa.New: iModelEntidade;
begin
  Result := Self.Create;
end;

procedure TModelEntidadePessoa.Open(AValue: string);
begin
  FPESSOA.Open(AValue);
end;

end.
