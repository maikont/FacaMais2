unit Model.Entidade.RegiaoMicroregiao;

interface

uses
  Data.DB,
  dbebr.factory.interfaces,
  Entidade.RegiaoMicroregiao,
  Model.Entidade.Interfaces,
  ormbr.container.dataset.interfaces;

type
  TModelRegiaoMicroregiao = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableREGIAO_MICROREGIAO: TDataSet;
  public
  { Public declarations }
    // Entities
    FREGIAO_MICROREGIAO: IContainerDataSet<TREGIAO_MICROREGIAO>;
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

{ TModelRegiaoMicroregiao }

procedure TModelRegiaoMicroregiao.Append;
begin
  FTableREGIAO_MICROREGIAO.DisableControls;
  try
    FREGIAO_MICROREGIAO.Close;
    FREGIAO_MICROREGIAO.Append;
  finally
    FTableREGIAO_MICROREGIAO.EnableControls;
  end;
end;

function TModelRegiaoMicroregiao.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if UNodusDB.Manager.DataSet(DataSet).InEditModes then
      FREGIAO_MICROREGIAO.Post;
    FREGIAO_MICROREGIAO.ApplyUpdates(MaxErros);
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

procedure TModelRegiaoMicroregiao.Cancel;
begin
  FREGIAO_MICROREGIAO.Cancel;
end;

procedure TModelRegiaoMicroregiao.Close;
begin
  FREGIAO_MICROREGIAO.Close;
end;

constructor TModelRegiaoMicroregiao.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableREGIAO_MICROREGIAO := UNodusDB.Factory.DataSet.MemTable.AsDataSet;
  FREGIAO_MICROREGIAO := TUNodusDBORMBrContainer<TREGIAO_MICROREGIAO>.Create(FConnection,FTableREGIAO_MICROREGIAO);
end;

function TModelRegiaoMicroregiao.DataSet: TDataSet;
begin
  Result := FREGIAO_MICROREGIAO.DataSet;
end;

procedure TModelRegiaoMicroregiao.Delete;
begin
  FREGIAO_MICROREGIAO.Delete;
end;

destructor TModelRegiaoMicroregiao.Destroy;
begin
  if Assigned(FTableREGIAO_MICROREGIAO) then
    FTableREGIAO_MICROREGIAO.Free;

  inherited;
end;

procedure TModelRegiaoMicroregiao.Edit;
begin
  FREGIAO_MICROREGIAO.Edit;
end;

function TModelRegiaoMicroregiao.EntityClass: TClass;
begin
  Result := TREGIAO_MICROREGIAO;
end;

class function TModelRegiaoMicroregiao.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelRegiaoMicroregiao.Open(AValue: string);
begin
  if AValue = '' then
    FREGIAO_MICROREGIAO.Open
  else
    FREGIAO_MICROREGIAO.Open(AValue);
end;

procedure TModelRegiaoMicroregiao.OpenWhere(const AWhere, AOrderBy: string);
begin
  FREGIAO_MICROREGIAO.OpenWhere(AWhere,AOrderBy);
end;

function TModelRegiaoMicroregiao.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName = '') or (AValue = '') then
    begin
      HMessage.Warning('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableREGIAO_MICROREGIAO.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do HMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
