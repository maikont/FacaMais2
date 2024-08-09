unit APPdb.Firedac.DataSet;

interface

uses
  APPdb.Interfaces,
  System.Classes,
  { FireDAC uses }
  FireDAC.Comp.Client,
  FireDAC.DApt,
  FireDAC.DApt.Intf,
  FireDAC.DatS,
  FireDAC.Stan.Param;

type
  TAPPdbFDDataSet = class(TInterfacedObject, iDataSet)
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

{ TAPPdbFDDataSet }

constructor TAPPdbFDDataSet.Create;
begin

end;

function TAPPdbFDDataSet.CreateMemTable: TComponent;
begin
  Result := TFDMemTable.Create(nil);
end;

function TAPPdbFDDataSet.CreateQuery(Connection : TComponent) : TComponent;
var
  Query : TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  if Connection <> nil then
    Query.Connection := (Connection as TFDConnection);
  Result := Query;
end;

function TAPPdbFDDataSet.CreateTable: TComponent;
begin
  Result := TFDMemTable.Create(nil);
end;

destructor TAPPdbFDDataSet.Destroy;
begin

  inherited;
end;

function TAPPdbFDDataSet.MemTable: TComponent;
begin
  Result := CreateMemTable;
end;

class function TAPPdbFDDataSet.New: iDataSet;
begin
  Result := Self.Create;
end;

function TAPPdbFDDataSet.Query(Connection : TComponent) : TComponent;
begin
  Result := CreateQuery(Connection);
end;

function TAPPdbFDDataSet.Table: TComponent;
begin
  Result := CreateTable;
end;

end.
