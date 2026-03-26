unit APPdb.DataSet;

interface

uses
  {$IFDEF FireDAC}
  APPdb.Firedac.DataSet,
  {$ELSE IFDEF Zeos}
  Appdb.Zeos.DataSet,
  {$ENDIF}
  Appdb.Interfaces,
  APPdb.Factory.DataSet,
  System.Classes;

type
  iAPPdbDataSet = interface
    ['{CB7CE671-4EBB-44A2-BC86-CBF070F02A2E}']
    function ClientDataSet : iDataSet;
    function DataSet : iDataSet;
  end;

  TAPPdbDataset = class(TInterfacedObject, iAPPdbDataSet)
  private
  { private declarations }
  public
  { public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iAPPdbDataSet;
  { iAPPdbDataSet declarations  }
    function ClientDataSet : iDataSet;
    function DataSet : iDataSet;
  end;

implementation

{ TAPPdbDataset }

function TAPPdbDataset.ClientDataSet: iDataSet;
begin
  Result := TAPPdbFactoryDataSet.New.ClientDataSet;
end;

constructor TAPPdbDataset.Create;
begin

end;

function TAPPdbDataset.DataSet: iDataSet;
begin
  Result := TAPPdbFactoryDataSet.New.DataSet;
end;

destructor TAPPdbDataset.Destroy;
begin

  inherited;
end;

class function TAPPdbDataset.New: iAPPdbDataSet;
begin
  Result := Self.Create;
end;

end.
