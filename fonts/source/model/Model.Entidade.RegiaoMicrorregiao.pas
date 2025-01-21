unit Model.Entidade.RegiaoMicrorregiao;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entities
  Entidade.RegiaoMicrorregiao,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelRegiaoMicrorregiao = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableREGIAO_MICRORREGIAO: TDataSet;
  public
  { Public declarations }
    // Entities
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

{ TModelRegiaoMicrorregiao }

procedure TModelRegiaoMicrorregiao.Append;
begin
  FTableREGIAO_MICRORREGIAO.DisableControls;
  try
    FREGIAO_MICRORREGIAO.Close;
    FREGIAO_MICRORREGIAO.Append;
  finally
    FTableREGIAO_MICRORREGIAO.EnableControls;
  end;
end;

function TModelRegiaoMicrorregiao.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if Database.DataSet(DataSet).InEditModes then
      FREGIAO_MICRORREGIAO.Post;
    FREGIAO_MICRORREGIAO.ApplyUpdates(MaxErros);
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

procedure TModelRegiaoMicrorregiao.Cancel;
begin
  FREGIAO_MICRORREGIAO.Cancel;
end;

procedure TModelRegiaoMicrorregiao.Close;
begin
  FREGIAO_MICRORREGIAO.Close;
end;

constructor TModelRegiaoMicrorregiao.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableREGIAO_MICRORREGIAO := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FREGIAO_MICRORREGIAO := TConexaoORMBrContainer<TREGIAO_MICRORREGIAO>.Create(FConnection,FTableREGIAO_MICRORREGIAO);
end;

function TModelRegiaoMicrorregiao.DataSet: TDataSet;
begin
  Result := FREGIAO_MICRORREGIAO.DataSet;
end;

procedure TModelRegiaoMicrorregiao.Delete;
begin
  FREGIAO_MICRORREGIAO.Delete;
end;

destructor TModelRegiaoMicrorregiao.Destroy;
begin
  if Assigned(FTableREGIAO_MICRORREGIAO) then
    FTableREGIAO_MICRORREGIAO.Free;

  inherited;
end;

procedure TModelRegiaoMicrorregiao.Edit;
begin
  FREGIAO_MICRORREGIAO.Edit;
end;

function TModelRegiaoMicrorregiao.EntityClass: TClass;
begin
  Result := TREGIAO_MICRORREGIAO;
end;

class function TModelRegiaoMicrorregiao.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelRegiaoMicrorregiao.Open(AValue: string);
begin
  if AValue = '' then
    FREGIAO_MICRORREGIAO.Open
  else
    FREGIAO_MICRORREGIAO.Open(AValue);
end;

procedure TModelRegiaoMicrorregiao.OpenWhere(const AWhere, AOrderBy: string);
begin
  FREGIAO_MICRORREGIAO.OpenWhere(AWhere,AOrderBy);
end;

function TModelRegiaoMicrorregiao.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = '') or (AValue = '') then
    begin
      MyMessage.Atencao('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableREGIAO_MICRORREGIAO.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
