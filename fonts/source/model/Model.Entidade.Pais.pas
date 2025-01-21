unit Model.Entidade.Pais;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entities
  Entidade.Pais,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelPais = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTablePAIS: TDataSet;
  public
  { Public declarations }
    // Entities
    FPAIS: IContainerDataSet<TPAIS>;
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

{ TModelPais }

procedure TModelPais.Append;
begin
  FTablePAIS.DisableControls;
  try
    FPAIS.Close;
    FPAIS.Append;
  finally
    FTablePAIS.EnableControls;
  end;
end;

function TModelPais.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if Database.DataSet(DataSet).InEditModes then
      FPAIS.Post;
    FPAIS.ApplyUpdates(MaxErros);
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

procedure TModelPais.Cancel;
begin
  FPAIS.Cancel;
end;

procedure TModelPais.Close;
begin
  FPAIS.Close;
end;

constructor TModelPais.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTablePAIS := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FPAIS := TConexaoORMBrContainer<TPAIS>.Create(FConnection,FTablePAIS);
end;

function TModelPais.DataSet: TDataSet;
begin
  Result := FPAIS.DataSet;
end;

procedure TModelPais.Delete;
begin
  FPAIS.Delete;
end;

destructor TModelPais.Destroy;
begin
  if Assigned(FTablePAIS) then
    FTablePAIS.Free;

  inherited;
end;

procedure TModelPais.Edit;
begin
  FPAIS.Edit;
end;

function TModelPais.EntityClass: TClass;
begin
  Result := TPAIS;
end;

class function TModelPais.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelPais.Open(AValue: string);
begin
  if AValue = '' then
    FPAIS.Open
  else
    FPAIS.Open(AValue);
end;

procedure TModelPais.OpenWhere(const AWhere, AOrderBy: string);
begin
  FPAIS.OpenWhere(AWhere,AOrderBy);
end;

function TModelPais.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = '') or (AValue = '') then
    begin
      MyMessage.Atencao('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTablePAIS.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
