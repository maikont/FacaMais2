unit APPdb.Jedi.DataSet;

interface

uses
  Data.DB,
  JvMemoryDataset,
  System.Classes;

type
  iAPPdbJvDataSet = interface
  ['{9334F6F8-9456-46CD-B99E-A779AC41E665}']
    function MemTable : TComponent;
  end;

  TAPPdbJvDataSet = class(TInterfacedObject, iAPPdbJvDataSet)
  private
  { Private declarations }
    function CreateMemTable : TComponent;
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iAPPdbJvDataSet;
  { declarations of iAPPdbJvDataSet }
    function MemTable : TComponent;
  protected
  { Protected declarations }
  end;

implementation

{ TAPPdbJvDataSet }

constructor TAPPdbJvDataSet.Create;
begin

end;

function TAPPdbJvDataSet.CreateMemTable: TComponent;
begin
  Result := TJvMemoryData.Create(nil);
end;

destructor TAPPdbJvDataSet.Destroy;
begin

  inherited;
end;

function TAPPdbJvDataSet.MemTable: TComponent;
begin
  Result := CreateMemTable;
end;

class function TAPPdbJvDataSet.New: iAPPdbJvDataSet;
begin
  Result := Self.Create;
end;

end.
