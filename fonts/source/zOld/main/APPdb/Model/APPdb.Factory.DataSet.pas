unit APPdb.Factory.DataSet;

interface

uses
  {$IFDEF FireDAC}
  APPdb.Firedac.DataSet,
  {$ELSE IFDEF Zeos}
  APPdb.Zeos.DataSet,
  {$ENDIF}
  Data.DB,
  Datasnap.DBClient,
  APPdb.Factory.Connection,
  APPdb.ClientDataSet.DataSet,
  APPdb.Interfaces,
  System.Classes,
  System.SysUtils;

type
  iAPPdbFactoryDataSet = interface
  ['{D714AE74-5D93-4114-A04D-431A10178413}']
    function ClientDataSet : iDataSet;
    function DataSet : iDataSet;
  end;

  TAPPdbFactoryDataSet = class(TInterfacedObject, iAPPdbFactoryDataSet)
  private
  { private declarations }
  public
  { public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iAPPdbFactoryDataSet;
  { iAPPdbFactoryDataSet declarations }
    function ClientDataSet : iDataSet;
    function DataSet : iDataSet;
  end;

implementation

{ TAPPdbFactoryDataSet }

function TAPPdbFactoryDataSet.ClientDataSet: iDataSet;
begin
  Result := TAPPdbClientDataSet.New;
end;

constructor TAPPdbFactoryDataSet.Create;
begin

end;

destructor TAPPdbFactoryDataSet.Destroy;
begin

  inherited;
end;

function TAPPdbFactoryDataSet.DataSet: iDataSet;
begin
  {$IFDEF FireDAC}
  Result := TAPPdbFDDataSet.New;
  {$ELSE IFDEF Zeos}
  Result := TAPPdbZDataSet.New;
  {$ENDIF}
end;

class function TAPPdbFactoryDataSet.New: iAPPdbFactoryDataSet;
begin
  Result := Self.Create;
end;

end.
