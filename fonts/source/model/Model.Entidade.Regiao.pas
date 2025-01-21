unit Model.Entidade.Regiao;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entities
  Entidade.Regiao,
  // Relations
  Entidade.RegiaoMicrorregiao,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelRegiao = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableREGIAO: TDataSet;
  // Relations
    FTableREGIAO_MICRORREGIAO: TDataSet;
  public
  { Public declarations }
    // Entities
    FREGIAO: IContainerDataSet<TREGIAO>;
    FREGIAO_MICRORREGIAO: IContainerDataSet<TREGIAO_MICRORREGIAO>;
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

{ TModelRegiao }

procedure TModelRegiao.Append;
begin
  FTableREGIAO.DisableControls;
  try
    FREGIAO.Close;
    FREGIAO.Append;
  finally
    FTableREGIAO.EnableControls;
  end;
end;

function TModelRegiao.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if Database.DataSet(DataSet).InEditModes then
      FREGIAO.Post;
    FREGIAO.ApplyUpdates(MaxErros);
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

procedure TModelRegiao.Cancel;
begin
  FREGIAO.Cancel;
end;

procedure TModelRegiao.Close;
begin
  FREGIAO.Close;
end;

constructor TModelRegiao.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableREGIAO := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FREGIAO := TConexaoORMBrContainer<TREGIAO>.Create(FConnection,FTableREGIAO);
  FTableREGIAO_MICRORREGIAO := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FREGIAO_MICRORREGIAO := TConexaoORMBrContainer<TREGIAO_MICRORREGIAO>.Create(FConnection,FTableREGIAO_MICRORREGIAO,FREGIAO.This);
end;

function TModelRegiao.DataSet: TDataSet;
begin
  Result := FREGIAO.DataSet;
end;

procedure TModelRegiao.Delete;
begin
  FREGIAO.Delete;
end;

destructor TModelRegiao.Destroy;
begin
  if Assigned(FTableREGIAO) then
    FTableREGIAO.Free;
  if Assigned(FTableREGIAO_MICRORREGIAO) then
    FTableREGIAO_MICRORREGIAO.Free;

  inherited;
end;

procedure TModelRegiao.Edit;
begin
  FREGIAO.Edit;
end;

function TModelRegiao.EntityClass: TClass;
begin
  Result := TREGIAO;
end;

class function TModelRegiao.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelRegiao.Open(AValue: string);
begin
  if AValue = '' then
    FREGIAO.Open
  else
    FREGIAO.Open(AValue);
end;

procedure TModelRegiao.OpenWhere(const AWhere, AOrderBy: string);
begin
  FREGIAO.OpenWhere(AWhere,AOrderBy);
end;

function TModelRegiao.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = '') or (AValue = '') then
    begin
      MyMessage.Atencao('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableREGIAO.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
