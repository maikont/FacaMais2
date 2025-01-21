unit Model.Entidade.Empresa;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entities
  Entidade.Empresa,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelEmpresa = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableEMPRESA: TDataSet;
    procedure OnBeforePost;
  public
  { Public declarations }
    // Entities
    FEMPRESA: IContainerDataSet<TEMPRESA>;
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

{ TModelEmpresa }

procedure TModelEmpresa.Append;
begin
  FTableEMPRESA.DisableControls;
  try
    FEMPRESA.Close;
    FEMPRESA.Append;
  finally
    FTableEMPRESA.EnableControls;
  end;
end;

function TModelEmpresa.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if Database.DataSet(DataSet).InEditModes then
    begin
      OnBeforePost;
      FEMPRESA.Post;
    end;
    FEMPRESA.ApplyUpdates(MaxErros);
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

procedure TModelEmpresa.Cancel;
begin
  FEMPRESA.Cancel;
end;

procedure TModelEmpresa.Close;
begin
  FEMPRESA.Close;
end;

constructor TModelEmpresa.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableEMPRESA := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
  FEMPRESA := TConexaoORMBrContainer<TEMPRESA>.Create(FConnection,FTableEMPRESA);
end;

function TModelEmpresa.DataSet: TDataSet;
begin
  Result := FEMPRESA.DataSet;
end;

procedure TModelEmpresa.Delete;
begin
  FEMPRESA.Delete;
end;

destructor TModelEmpresa.Destroy;
begin
  if Assigned(FTableEMPRESA) then
    FTableEMPRESA.Free;

  inherited;
end;

procedure TModelEmpresa.Edit;
begin
  FEMPRESA.Edit;
end;

function TModelEmpresa.EntityClass: TClass;
begin
  Result := TEMPRESA;
end;

class function TModelEmpresa.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelEmpresa.OnBeforePost;
begin
  with FEMPRESA.DataSet do
  begin
    FieldByName('TEL1_NUM').AsString := OnlyNumber(FieldByName('TEL1_NUM').AsString);
    FieldByName('TEL2_NUM').AsString := OnlyNumber(FieldByName('TEL2_NUM').AsString);
    FieldByName('TEL3_NUM').AsString := OnlyNumber(FieldByName('TEL3_NUM').AsString);
  end;
end;

procedure TModelEmpresa.Open(AValue: string);
begin
  if AValue = '' then
    FEMPRESA.Open
  else
    FEMPRESA.Open(AValue);
end;

procedure TModelEmpresa.OpenWhere(const AWhere, AOrderBy: string);
begin
  FEMPRESA.OpenWhere(AWhere,AOrderBy);
end;

function TModelEmpresa.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = ') or (AValue = ') then
    begin
      MyMessage.Atencao('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableEMPRESA.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
