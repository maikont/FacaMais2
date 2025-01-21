unit Model.Entidade.EstadoIcms;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entities
  Entidade.EstadoIcms,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelEstadoIcms = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableESTADO_ICMS: TDataSet;
  public
  { Public declarations }
    // Entities
    FESTADO_ICMS: IContainerDataSet<TESTADO_ICMS>;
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

{ TModelEstadoIcms }

procedure TModelEstadoIcms.Append;
begin
  FTableESTADO_ICMS.DisableControls;
  try
    FESTADO_ICMS.Close;
    FESTADO_ICMS.Append;
  finally
    FTableESTADO_ICMS.EnableControls;
  end;
end;

function TModelEstadoIcms.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if Database.DataSet(DataSet).InEditModes then
      FESTADO_ICMS.Post;
    FESTADO_ICMS.ApplyUpdates(MaxErros);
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

procedure TModelEstadoIcms.Cancel;
begin
  FESTADO_ICMS.Cancel;
end;

procedure TModelEstadoIcms.Close;
begin
  FESTADO_ICMS.Close;
end;

constructor TModelEstadoIcms.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableESTADO_ICMS := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FESTADO_ICMS := TConexaoORMBrContainer<TESTADO_ICMS>.Create(FConnection,FTableESTADO_ICMS);
end;

function TModelEstadoIcms.DataSet: TDataSet;
begin
  Result := FESTADO_ICMS.DataSet;
end;

procedure TModelEstadoIcms.Delete;
begin
  FESTADO_ICMS.Delete;
end;

destructor TModelEstadoIcms.Destroy;
begin
  if Assigned(FTableESTADO_ICMS) then
    FTableESTADO_ICMS.Free;

  inherited;
end;

procedure TModelEstadoIcms.Edit;
begin
  FESTADO_ICMS.Edit;
end;

function TModelEstadoIcms.EntityClass: TClass;
begin
  Result := TESTADO_ICMS;
end;

class function TModelEstadoIcms.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelEstadoIcms.Open(AValue: string);
begin
  if AValue = '' then
    FESTADO_ICMS.Open
  else
    FESTADO_ICMS.Open(AValue);
end;

procedure TModelEstadoIcms.OpenWhere(const AWhere, AOrderBy: string);
begin
  FESTADO_ICMS.OpenWhere(AWhere,AOrderBy);
end;

function TModelEstadoIcms.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = '') or (AValue = '') then
    begin
      MyMessage.Atencao('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableESTADO_ICMS.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
