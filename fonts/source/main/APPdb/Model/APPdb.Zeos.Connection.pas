unit APPdb.Zeos.Connection;

interface

uses
  Data.DB,
  APPdb.Interfaces,
  System.Classes,
  System.SysUtils,
  { Zeos uses }
  ZAbstractConnection,
  ZConnection;

type
  TAPPdbZConnection = class(TInterfacedObject, iConnection, iConnectionParam)
  private
  { private declarations }
    FConnection : TZConnection;
    FDataBase : string;
    FDriverID : string;
    FUserName : string;
    FPassword : string;
    FDLL : string;
    FSQLDialect : string;
    FServer : string;
    FPort : string;
    FEndParamentros : iConnection;
    procedure LerParametros(const AConnected : Boolean);
  public
  { public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iConnection;
  { iConnection declarations }
    function Connect : iConnection; overload;
    function Connect(const AConnected : Boolean) : iConnection; overload;
    function Param : iConnectionParam;
    function Component : TComponent;

  { iConnectionParam declarations }
    function DataBase(Value : string) : iConnectionParam;
    function DriverID(Value : string) : iConnectionParam;
    function UserName(Value : string) : iConnectionParam;
    function Password(Value : string) : iConnectionParam;
    function DLL(Value : string) : iConnectionParam;
    function SQLDialect(Value : string) : iConnectionParam;
    function Server(Value : string) : iConnectionParam;
    function Port(Value : string) : iConnectionParam;
    function EndParamentros : iConnection;
  end;

implementation

{ TAPPdbZConnection }

function TAPPdbZConnection.Component: TComponent;
begin
  Result := FConnection;
end;

function TAPPdbZConnection.Connect: iConnection;
begin
  Result := Connect(True);
end;

function TAPPdbZConnection.Connect(const AConnected: Boolean): iConnection;
begin
  Result := Self;
  LerParametros(AConnected);
end;

constructor TAPPdbZConnection.Create;
begin
  FConnection := TZConnection.Create(nil);
end;

function TAPPdbZConnection.DataBase(Value : string) : iConnectionParam;
begin
  Result := Self;
  FDataBase := Value;
end;

destructor TAPPdbZConnection.Destroy;
begin

  inherited;
end;

function TAPPdbZConnection.DLL(Value : string) : iConnectionParam;
begin
  Result := Self;
  FDLL := Value;
end;

function TAPPdbZConnection.DriverID(Value : string) : iConnectionParam;
begin
  Result := Self;
  FDriverID := Value;
end;

function TAPPdbZConnection.EndParamentros: iConnection;
begin
  Result := Self;
end;

procedure TAPPdbZConnection.LerParametros(const AConnected : Boolean);
begin
  with FConnection do
  begin
    Connected := False;
    if FDataBase <> '' then
      Database := FDataBase;
    if FServer <> '' then
      HostName := FServer;
    if FPassword <> '' then
      Password := FPassword;
    if FPort <> '' then
      Port := StrToInt(FPort);
    if FDriverID <> '' then
      Protocol := FDriverID;
    if FUserName <> '' then
      User := FUserName;
    Connected := AConnected;
  end;
end;

class function TAPPdbZConnection.New: iConnection;
begin
  Result := Self.Create;
end;

function TAPPdbZConnection.Param: iConnectionParam;
begin
  Result := Self;
end;

function TAPPdbZConnection.Password(Value : string) : iConnectionParam;
begin
  Result := Self;
  FPassword := Value;
end;

function TAPPdbZConnection.Port(Value : string) : iConnectionParam;
begin
  Result := Self;
  FPort := Value;
end;

function TAPPdbZConnection.Server(Value : string) : iConnectionParam;
begin
  Result := Self;
  FServer := Value;
end;

function TAPPdbZConnection.SQLDialect(Value : string) : iConnectionParam;
begin
  Result := Self;
  FSQLDialect := Value;
end;

function TAPPdbZConnection.UserName(Value : string) : iConnectionParam;
begin
  Result := Self;
  FUserName := Value;
end;

end.
