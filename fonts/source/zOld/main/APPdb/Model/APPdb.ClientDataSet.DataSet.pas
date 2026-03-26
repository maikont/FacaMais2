unit APPdb.ClientDataSet.DataSet;

interface

uses
  APPdb.Interfaces,
  System.Classes,
  { ClientDataSet uses }
  DataSnap.DBClient;

type
  TAPPdbClientDataSet = class(TInterfacedObject, iDataSet)
  private
  { private declarations }
    function CreateTable : TComponent;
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

{ TAPPdbClientDataSet }

constructor TAPPdbClientDataSet.Create;
begin

end;

function TAPPdbClientDataSet.CreateTable: TComponent;
begin
  Result := TClientDataSet.Create(nil);
end;

destructor TAPPdbClientDataSet.Destroy;
begin

  inherited;
end;

function TAPPdbClientDataSet.MemTable: TComponent;
begin
  Result := CreateTable;
end;

class function TAPPdbClientDataSet.New: iDataSet;
begin
  Result := Self.Create;
end;

function TAPPdbClientDataSet.Query(Connection: TComponent): TComponent;
begin
  Result := CreateTable
end;

function TAPPdbClientDataSet.Table: TComponent;
begin
  Result := CreateTable;
end;

end.
