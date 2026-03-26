unit Model.Entidade.CadEmpresa;

interface

uses
  // OrmBr
  dbebr.factory.interfaces,
  ormbr.container.dataset.interfaces,
  // Entities
  Entidade.CadEmpresa,
  //
  Data.DB,
  Model.Entidade.Interfaces;

type
  TModelCadEmpresa = class(TInterfacedObject, iModelEntidade)
  private
  { Private declarations }
    FConnection: IDBConnection;
    FTableCADEMPRESA: TDataSet;
  public
  { Public declarations }
    // Entities
    FCADEMPRESA: IContainerDataSet<TCAD_EMPRESA>;
    //
    constructor Create(AConnection: IDBConnection);
    destructor Destroy; override;
    class function New(AConnection: IDBConnection): iModelEntidade;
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

{ TModelCadEmpresa }

procedure TModelCadEmpresa.Append;
begin
  FTableCADEMPRESA.DisableControls;
  try
    FCADEMPRESA.Close;
    FCADEMPRESA.Append;
  finally
    FTableCADEMPRESA.EnableControls;
  end;
end;

function TModelCadEmpresa.ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
begin
  Result := False;
  try
    if UNodusDB.Manager.DataSet(DataSet).InEditModes then
      FCADEMPRESA.Post;
    FCADEMPRESA.ApplyUpdates(MaxErros);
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

procedure TModelCadEmpresa.Cancel;
begin
  FCADEMPRESA.Cancel;
end;

procedure TModelCadEmpresa.Close;
begin
  FCADEMPRESA.Close;
end;

constructor TModelCadEmpresa.Create(AConnection: IDBConnection);
begin
  FConnection := AConnection;
  FTableCADEMPRESA := UNodusDB.Factory.DataSet.MemTable.AsDataSet;
  FCADEMPRESA := TUNodusDBORMBrContainer<TCAD_EMPRESA>.Create(FConnection,FTableCADEMPRESA);
end;

function TModelCadEmpresa.DataSet: TDataSet;
begin
  Result := FCADEMPRESA.DataSet;
end;

procedure TModelCadEmpresa.Delete;
begin
  FCADEMPRESA.Delete;
end;

destructor TModelCadEmpresa.Destroy;
begin
  if Assigned(FTableCADEMPRESA) then
    FTableCADEMPRESA.Free;

  inherited;
end;

procedure TModelCadEmpresa.Edit;
begin
  FCADEMPRESA.Edit;
end;

function TModelCadEmpresa.EntityClass: TClass;
begin
  Result := TCAD_EMPRESA;
end;

class function TModelCadEmpresa.New(AConnection: IDBConnection) : iModelEntidade;
begin
  Result := Self.Create(AConnection);
end;

procedure TModelCadEmpresa.Open(AValue: string);
begin
  if AValue='' then FCADEMPRESA.Open
  else FCADEMPRESA.Open(AValue);
end;

procedure TModelCadEmpresa.OpenWhere(const AWhere, AOrderBy: string);
begin
  FCADEMPRESA.OpenWhere(AWhere,AOrderBy);
end;

function TModelCadEmpresa.SetValueId(AColumnName, AValue: string): Boolean;
begin
  Result := False;
  try
    if (AColumnName='') or (AValue='') then
    begin
      Manager.NewMessage.Warning('Set Value','O nome da coluna ou código do cadastro não foi definido.');
      Exit;
    end;
    FTableCADEMPRESA.FieldByName(AColumnName).AsString := AValue;
    Result := True;
  except
    on e:Exception do
      Manager.NewMessage.Exception(e,Self.UnitName,'SetValueId');
  end;
end;

end.
