unit Model.Entidade.Estado;

interface

uses
  Data.DB,
  dbebr.factory.interfaces,
  Entidade.Estado,
  Entidade.EstadoIcms,
  Model.Entidade.Interfaces,
  ormbr.container.dataset.interfaces;

type
  TModelEstado = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableESTADO: TDataSet;
  // Relations
    FTableESTADO_ICMS: TDataSet;
  public
  { Public declarations }
    // Entities
    FESTADO: IContainerDataSet<TESTADO>;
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
  Helper,
  System.SysUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.NodusDB.ORMBr.Container;

{ TModelEstado }

procedure TModelEstado.Append;
begin
  FTableESTADO.DisableControls;
  try
    FESTADO.Close;
    FESTADO.Append;
  finally
    FTableESTADO.EnableControls;
  end;
end;

function TModelEstado.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if UNodusDB.Manager.DataSet(DataSet).InEditModes then
      FESTADO.Post;
    FESTADO.ApplyUpdates(MaxErros);
    if CommitAfterUpdate then
      FConnection.Commit;
    Result := True;
  except
    on e:Exception do
    begin
      FConnection.Rollback;
      HMessage.Exception(e,Self.UnitName,'ApplyUpdates');
    end;
  end;
end;

procedure TModelEstado.Cancel;
begin
  FESTADO.Cancel;
end;

procedure TModelEstado.Close;
begin
  FESTADO.Close;
end;

constructor TModelEstado.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableESTADO := UNodusDB.Factory.DataSet.MemTable.AsDataSet;
  FESTADO := TUNodusDBORMBrContainer<TESTADO>.Create(FConnection,FTableESTADO);
  FTableESTADO_ICMS := UNodusDB.Factory.DataSet.MemTable.AsDataSet;
  FESTADO_ICMS := TUNodusDBORMBrContainer<TESTADO_ICMS>.Create(FConnection,FTableESTADO_ICMS,FESTADO.This);
end;

function TModelEstado.DataSet: TDataSet;
begin
  Result := FESTADO.DataSet;
end;

procedure TModelEstado.Delete;
begin
  FESTADO.Delete;
end;

destructor TModelEstado.Destroy;
begin
  if Assigned(FTableESTADO) then
    FTableESTADO.Free;
  if Assigned(FTableESTADO_ICMS) then
    FTableESTADO_ICMS.Free;

  inherited;
end;

procedure TModelEstado.Edit;
begin
  FESTADO.Edit;
end;

function TModelEstado.EntityClass: TClass;
begin
  Result := TESTADO;
end;

class function TModelEstado.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelEstado.Open(AValue: string);
begin
  if AValue = '' then
    FESTADO.Open
  else
    FESTADO.Open(AValue);
end;

procedure TModelEstado.OpenWhere(const AWhere, AOrderBy: string);
begin
  FESTADO.OpenWhere(AWhere,AOrderBy);
end;

function TModelEstado.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = '') or (AValue = '') then
    begin
      HMessage.Warning('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableESTADO.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do HMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
