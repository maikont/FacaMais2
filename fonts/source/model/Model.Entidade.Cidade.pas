unit Model.Entidade.Cidade;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entities
  Entidade.Cidade,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelCidade = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableCIDADE: TDataSet;
  public
  { Public declarations }
    // Entities
    FCIDADE: IContainerDataSet<TCIDADE>;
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
  Conexao.ORMBr.Connection,
  Conexao.ORMBr.Container,
  System.MyUtils,
  System.SysUtils,
  Tools4D,
  Tools4D.Router,
  Tools4D.Router.Conexao;

{ TModelCidade }

procedure TModelCidade.Append;
begin
  FTableCIDADE.DisableControls;
  try
    FCIDADE.Close;
    FCIDADE.Append;
  finally
    FTableCIDADE.EnableControls;
  end;
end;

function TModelCidade.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if Database.DataSet(DataSet).InEditModes then
      FCIDADE.Post;
    FCIDADE.ApplyUpdates(MaxErros);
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

procedure TModelCidade.Cancel;
begin
  FCIDADE.Cancel;
end;

procedure TModelCidade.Close;
begin
  FCIDADE.Close;
end;

constructor TModelCidade.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableCIDADE := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FCIDADE := TConexaoORMBrContainer<TCIDADE>.Create(FConnection,FTableCIDADE);
end;

function TModelCidade.DataSet: TDataSet;
begin
  Result := FCIDADE.DataSet;
end;

procedure TModelCidade.Delete;
begin
  FCIDADE.Delete;
end;

destructor TModelCidade.Destroy;
begin
  if Assigned(FTableCIDADE) then
    FTableCIDADE.Free;

  inherited;
end;

procedure TModelCidade.Edit;
begin
  FCIDADE.Edit;
end;

function TModelCidade.EntityClass: TClass;
begin
  Result := TCIDADE;
end;

class function TModelCidade.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelCidade.Open(AValue: string);
begin
  if AValue = '' then
    FCIDADE.Open
  else
    FCIDADE.Open(AValue);
end;

procedure TModelCidade.OpenWhere(const AWhere, AOrderBy: string);
begin
  FCIDADE.OpenWhere(AWhere,AOrderBy);
end;

function TModelCidade.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = '') or (AValue = '') then
    begin
      MyMessage.Atencao('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableCIDADE.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
