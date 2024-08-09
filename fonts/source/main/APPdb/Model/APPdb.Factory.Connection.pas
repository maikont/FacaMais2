unit APPdb.Factory.Connection;

interface

uses
  {$IFDEF FireDAC}
  APPdb.Firedac.Connection,
  {$ELSE IFDEF Zeos}
  APPdb.Zeos.Connection,
  {$ENDIF}

  APPdb.Interfaces;

type
  iAPPdbFactoryConnection = interface
    ['{4B22C0EF-741D-4D83-A868-8F73C48B4429}']
    function Connection : iConnection;
  end;

  TAPPdbFactoryConnection = class(TInterfacedObject, iAPPdbFactoryConnection)
  private
  { private declarations }
  public
  { public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iAPPdbFactoryConnection;
  { iAPPdbFactoryConnection declarations }
    function Connection : iConnection;
  end;

implementation

{ TAPPdbFactoryConnection }

constructor TAPPdbFactoryConnection.Create;
begin

end;

destructor TAPPdbFactoryConnection.Destroy;
begin

  inherited;
end;

function TAPPdbFactoryConnection.Connection: iConnection;
begin
  {$IFDEF FireDAC}
  Result := TAPPdbFDConnection.New;
  {$ELSE IFDEF Zeos}
  Result := TAPPdbZConnection.New;
  {$ENDIF}
end;

class function TAPPdbFactoryConnection.New: iAPPdbFactoryConnection;
begin
  Result := Self.Create;
end;

end.
