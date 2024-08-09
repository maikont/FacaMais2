unit APPdb.Firedac.Connection;

interface

uses
  Data.DB,
  APPdb.Interfaces,
  System.Classes,
  System.SysUtils,
  { FireDAC uses }
  FireDAC.Comp.Client,
  FireDAC.Comp.UI,
  FireDAC.Phys,
  FireDAC.Phys.FB,
  FireDAC.Phys.FBDef,
  FireDAC.Phys.IBBase,
  FireDAC.Phys.Intf,
  FireDAC.Phys.SQLite,
  FireDAC.Stan.Async,
  FireDAC.Stan.Def,
  FireDAC.Stan.Error,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Pool,
  FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait;

type
  TAPPdbFDConnection = class(TInterfacedObject, iConnection, iConnectionParam)
  private
  { private declarations }
    FConnection : TFDConnection;
    FWaitCursor: TFDGUIxWaitCursor;
    FFBDriverLink: TFDPhysFBDriverLink;
    FDataBase : string;
    FDriverID : string;
    FUserName : string;
    FPassword : string;
    FDLL : string;
    FSQLDialect : string;
    FServer : string;
    FPort : string;
//    FEndParamentros : iConnection;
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

{ TAPPdbFDConnection }

function TAPPdbFDConnection.Component: TComponent;
begin
  Result := FConnection;
end;

function TAPPdbFDConnection.Connect: iConnection;
begin
  Result := Connect(True);
end;

function TAPPdbFDConnection.Connect(const AConnected: Boolean): iConnection;
begin
  Result := Self;
  LerParametros(AConnected);
end;

constructor TAPPdbFDConnection.Create;
begin
  FConnection := TFDConnection.Create(nil);
  FFBDriverLink := TFDPhysFBDriverLink.Create(nil);
  FWaitCursor := TFDGUIxWaitCursor.Create(nil);
end;

function TAPPdbFDConnection.DataBase(Value : string) : iConnectionParam;
begin
  Result := Self;
  FDataBase := Value;
end;

destructor TAPPdbFDConnection.Destroy;
begin

  inherited;
end;

function TAPPdbFDConnection.DLL(Value : string) : iConnectionParam;
begin
  Result := Self;
  FDLL := Value;
end;

function TAPPdbFDConnection.DriverID(Value : string) : iConnectionParam;
begin
  Result := Self;
  FDriverID := Value;
end;

function TAPPdbFDConnection.EndParamentros: iConnection;
begin
  Result := Self;
end;

procedure TAPPdbFDConnection.LerParametros(const AConnected : Boolean);
begin
  with FConnection do
  begin
    Connected := False;
    with Params do
    begin
      Add('Database=' + FDatabase);
      Add('DriverID=' + FDriverID);
      Add('Password=' + FPassword);
      Add('Port=' + FPort);
      Add('Server=' + FServer);
      Add('User_Name=' + FUserName);
    end;
    Connected := AConnected;
  end;
end;

class function TAPPdbFDConnection.New: iConnection;
begin
  Result := Self.Create;
end;

function TAPPdbFDConnection.Param: iConnectionParam;
begin
  Result := Self;
end;

function TAPPdbFDConnection.Password(Value : string) : iConnectionParam;
begin
  Result := Self;
  FPassword := Value;
end;

function TAPPdbFDConnection.Port(Value : string) : iConnectionParam;
begin
  Result := Self;
  FPort := Value;
end;

function TAPPdbFDConnection.Server(Value : string) : iConnectionParam;
begin
  Result := Self;
  FServer := Value;
end;

function TAPPdbFDConnection.SQLDialect(Value : string) : iConnectionParam;
begin
  Result := Self;
  FSQLDialect := Value;
end;

function TAPPdbFDConnection.UserName(Value : string) : iConnectionParam;
begin
  Result := Self;
  FUserName := Value;
end;

end.
