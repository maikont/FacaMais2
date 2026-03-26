unit APPdb.Zeos.DataSet;

interface

uses
  APPdb.Interfaces,
  APPdb.Jedi.DataSet,
  System.Classes,
  { Zeos uses }
  ZAbstractDataset,
  ZConnection,
  ZDataset;

type
  TAPPdbZDataSet = class(TInterfacedObject, iDataSet)
  private
  { private declarations }
    function CreateQuery(Connection : TComponent) : TComponent;
    function CreateTable : TComponent;
    function CreateMemTable : TComponent;
  public
  { public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iDataSet;
  { iDataSet declarations }
    function Query(Connection : TComponent) : TComponent;
    function Table : TComponent;
    function MemTable : TComponent;
  end;

implementation

{ TAPPdbZDataSet }

constructor TAPPdbZDataSet.Create;
begin

end;

function TAPPdbZDataSet.CreateMemTable: TComponent;
begin
  Result := TAPPdbJvDataSet.New.MemTable;
end;

function TAPPdbZDataSet.CreateQuery(Connection : TComponent) : TComponent;
var
  Query : TZQuery;
begin
  Query := TZQuery.Create(nil);
  if Connection <> nil then
    Query.Connection := TZConnection(Connection);
  Result := Query;
end;

function TAPPdbZDataSet.CreateTable: TComponent;
begin
  Result := TZTable.Create(nil);
end;

destructor TAPPdbZDataSet.Destroy;
begin

  inherited;
end;

function TAPPdbZDataSet.MemTable: TComponent;
begin
  Result := CreateMemTable;
end;

class function TAPPdbZDataSet.New: iDataSet;
begin
  Result := Self.Create;
end;

function TAPPdbZDataSet.Query(Connection : TComponent) : TComponent;
begin
  Result := CreateQuery(Connection);
end;

function TAPPdbZDataSet.Table: TComponent;
begin
  Result := CreateTable;
end;

end.
