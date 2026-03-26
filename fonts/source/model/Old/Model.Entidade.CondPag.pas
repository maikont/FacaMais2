unit Model.Entidade.CondPag;

interface

uses
  Entidade.CondPag,
  // Relations
  Entidade.CondPagDia,
  // EndRelations
  Data.DB,
  Model.Entidade.Interfaces,
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces;

type
  TModelCondPagto = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableCOND_PAGTO: TDataSet;
  // Relations
    FTableCOND_PAGTO_DIA: TDataSet;
  public
  { Public declarations }
    // Entities
    FCOND_PAGTO: IContainerDataSet<TCOND_PAGTO>;
    FCOND_PAGTO_DIA: IContainerDataSet<TCOND_PAGTO_DIA>;
    // EndEntities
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
  App.Manager,
  System.SysUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.NodusDB.ORMBr.Container;

{ TModelCondPagto }

procedure TModelCondPagto.Append;
begin
  FTableCOND_PAGTO.DisableControls;
  try
    FCOND_PAGTO.Close;
    FCOND_PAGTO.Append;
  finally
    FTableCOND_PAGTO.EnableControls;
  end;
end;

function TModelCondPagto.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if UNodusDB.Manager.DataSet(DataSet).InEditModes then
      FCOND_PAGTO.Post;
    FCOND_PAGTO.ApplyUpdates(MaxErros);
    if CommitAfterUpdate then
      FConnection.Commit;
    Result := True;
  except
    on e:Exception do
    begin
      FConnection.Rollback;
      Manager.NewMessage.Exception(e,Self.UnitName,'ApplyUpdates');
    end;
  end;
end;

procedure TModelCondPagto.Cancel;
begin
  FCOND_PAGTO.Cancel;
end;

procedure TModelCondPagto.Close;
begin
  FCOND_PAGTO.Close;
end;

constructor TModelCondPagto.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableCOND_PAGTO := UNodusDB.Factory.DataSet.MemTable.AsDataSet;
  FCOND_PAGTO := TUNodusDBORMBrContainer<TCOND_PAGTO>.Create(FConnection,FTableCOND_PAGTO);

  FTableCOND_PAGTO_DIA := UNodusDB.Factory.DataSet.MemTable.AsDataSet;
  FCOND_PAGTO_DIA := TUNodusDBORMBrContainer<TCOND_PAGTO_DIA>.Create(FConnection,FTableCOND_PAGTO_DIA,FCOND_PAGTO.This);
end;

function TModelCondPagto.DataSet: TDataSet;
begin
  Result := FCOND_PAGTO.DataSet;
end;

procedure TModelCondPagto.Delete;
begin
  FCOND_PAGTO.Delete;
end;

destructor TModelCondPagto.Destroy;
begin
  if Assigned(FTableCOND_PAGTO) then
    FTableCOND_PAGTO.Free;
  if Assigned(FTableCOND_PAGTO_DIA) then
    FTableCOND_PAGTO_DIA.Free;

  inherited;
end;

procedure TModelCondPagto.Edit;
begin
  FCOND_PAGTO.Edit;
end;

function TModelCondPagto.EntityClass: TClass;
begin
  Result := TCOND_PAGTO;
end;

class function TModelCondPagto.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelCondPagto.Open(AValue: string);
begin
  FCOND_PAGTO.Open(AValue);
end;

procedure TModelCondPagto.OpenWhere(const AWhere, AOrderBy: string);
begin
  FCOND_PAGTO.OpenWhere(AWhere,AOrderBy);
end;

function TModelCondPagto.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = '') or (AValue = '') then
    begin
      Manager.NewMessage.Warning('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableCOND_PAGTO.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      Manager.NewMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
