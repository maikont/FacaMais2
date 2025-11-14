unit Model.Entidade.CondPagtoDia;

interface

uses
  Entidade.CondPagtoDia,
  Data.DB,
  Model.Entidade.Interfaces,
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces;

type
  TModelCondPagtoDia = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableCOND_PAGTO_DIA: TDataSet;
  public
  { Public declarations }
    // Entities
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
  Helper,
  System.SysUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.NodusDB.ORMBr.Container;

{ TModelCondPagtoDia }

procedure TModelCondPagtoDia.Append;
begin
  FTableCOND_PAGTO_DIA.DisableControls;
  try
    FCOND_PAGTO_DIA.Close;
    FCOND_PAGTO_DIA.Append;
  finally
    FTableCOND_PAGTO_DIA.EnableControls;
  end;
end;

function TModelCondPagtoDia.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if UNodusDB.Manager.DataSet(DataSet).InEditModes then
      FCOND_PAGTO_DIA.Post;
    FCOND_PAGTO_DIA.ApplyUpdates(MaxErros);
    if CommitAfterUpdate then
      FConnection.Commit;
    Result := True;
  except
    on e:Exception do
    begin
      FConnection.Rollback;
      HMessage.Exception.Exception(e,Self.UnitName,'ApplyUpdates');
    end;
  end;
end;

procedure TModelCondPagtoDia.Cancel;
begin
  FCOND_PAGTO_DIA.Cancel;
end;

procedure TModelCondPagtoDia.Close;
begin
  FCOND_PAGTO_DIA.Close;
end;

constructor TModelCondPagtoDia.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableCOND_PAGTO_DIA := UNodusDB.Factory.DataSet.MemTable.AsDataSet;
  FCOND_PAGTO_DIA := TUNodusDBORMBrContainer<TCOND_PAGTO_DIA>.Create(FConnection,FTableCOND_PAGTO_DIA);
end;

function TModelCondPagtoDia.DataSet: TDataSet;
begin
  Result := FCOND_PAGTO_DIA.DataSet;
end;

procedure TModelCondPagtoDia.Delete;
begin
  FCOND_PAGTO_DIA.Delete;
end;

destructor TModelCondPagtoDia.Destroy;
begin
  if Assigned(FTableCOND_PAGTO_DIA) then
    FTableCOND_PAGTO_DIA.Free;

  inherited;
end;

procedure TModelCondPagtoDia.Edit;
begin
  FCOND_PAGTO_DIA.Edit;
end;

function TModelCondPagtoDia.EntityClass: TClass;
begin
  Result := TCOND_PAGTO_DIA;
end;

class function TModelCondPagtoDia.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelCondPagtoDia.Open(AValue: string);
begin
  FCOND_PAGTO_DIA.Open(AValue);
end;

procedure TModelCondPagtoDia.OpenWhere(const AWhere, AOrderBy: string);
begin
  FCOND_PAGTO_DIA.OpenWhere(AWhere,AOrderBy);
end;

function TModelCondPagtoDia.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName ='') or (AValue ='') then
    begin
      HMessage.Warning.Warning('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableCOND_PAGTO_DIA.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      HMessage.Exception.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
