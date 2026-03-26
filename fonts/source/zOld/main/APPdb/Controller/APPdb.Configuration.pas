unit APPdb.Configuration;

interface

uses
  APPdb.Interfaces,
  APPdb.Utils,
  DelphiTools,
  System.Classes,
  System.SysUtils;

type
  iAPPdbConfiguration = interface
  ['{0BFB2AA5-755D-4A9E-9E1C-0D2249BF9E63}']
    function Connection(AConnection : TComponent; const AConnName : string) : iAPPdbConfiguration;
    function SetParam(AConnected : Boolean = False) : Boolean;
  end;

  TAPPdbConfiguration = class(TInterfacedObject, iAPPdbConfiguration)
  private
  { Private declarations }
    FConnection : TComponent;
    FConnName : string;
    FIniFile : string;

    FDataBase : string;
    FDriverID : string;
    FUserName : string;
    FPassword : string;
    FDLL : string;
    FSQLDialect : string;
    FServer : string;
    FPort : string;

    procedure ReadParam;
    {$IFDEF FireDAC}
    function SetParamFireDAC(AConnected : Boolean = False) : Boolean;
    {$ELSE IFDEF Zeos}
    function SetParamZeos(AConnected : Boolean = False) : Boolean;
    {$ENDIF}
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iAPPdbConfiguration;
  { declarations of iAPPdbConfiguration }
    function Connection(AConnection : TComponent; const AConnName : string) : iAPPdbConfiguration;
    function SetParam(AConnected : Boolean = False) : Boolean;
  protected
  { Protected declarations }
  end;

implementation

uses
  {$IFDEF FireDAC}
  FireDAC.Comp.Client,
  {$ELSE IFDEF FireDAC}
  ZConnection,
  {$ENDIF}
  APPdb.Factory.Connection;

{ TAPPdbConfiguration }

function TAPPdbConfiguration.Connection(AConnection : TComponent; const AConnName : string) : iAPPdbConfiguration;
begin
  Result := Self;
  FConnection := AConnection;
  FConnName := AConnName;
  FIniFile := Concat(ExtractFilePath(ParamStr(0)),'database\conexao.ini');

  if FConnection = nil then
    raise Exception.Create(Concat('O componente de conexão não foi instaciado.',
      'Se o problema persisrir contate o administrador do sistema!'));
  if FConnName = '' then
    raise Exception.Create(Concat('O nome da conexão não foi definido.',
      'Contate o administrador do sistema!'));
  if not FileExists(FIniFile) then
    raise Exception.Create(Concat('Arquivo .ini não localizado na pasta: ',FIniFile,'.',
      'Se o problema persisrir contate o administrador do sistema!'));
end;

constructor TAPPdbConfiguration.Create;
begin

end;

destructor TAPPdbConfiguration.Destroy;
begin

  inherited;
end;

class function TAPPdbConfiguration.New: iAPPdbConfiguration;
begin
  Result := Self.Create;
end;

procedure TAPPdbConfiguration.ReadParam;
begin
  FDataBase   := ReadIni(FIniFile,FConnName,'DataBase');
  FDriverID   := ReadIni(FIniFile,FConnName,'DriverID');
  FUserName   := ReadIni(FIniFile,FConnName,'UserName');
  FPassword   := ReadIni(FIniFile,FConnName,'Password');
  FDLL        := ReadIni(FIniFile,FConnName,'DLL');
  FSQLDialect := ReadIni(FIniFile,FConnName,'SQLDialect');
  FServer     := ReadIni(FIniFile,FConnName,'Server');
  FPort       := ReadIni(FIniFile,FConnName,'Port');
end;

function TAPPdbConfiguration.SetParam(AConnected : Boolean = False) : Boolean;
begin
  ReadParam;
  {$IFDEF FireDAC}
  Result := SetParamFireDAC(AConnected);
  {$ELSE IFDEF FireDAC}
  Result := SetParamZeos(AConnected);
  {$ENDIF}
end;

{$IFDEF FireDAC}
function TAPPdbConfiguration.SetParamFireDAC(AConnected : Boolean = False) : Boolean;
begin
  Result := False;
  with TFDConnection(FConnection) do
  begin
    Connected := False;
    Params.Clear;
    Params.Add('Database='+FDataBase);
    Params.Add('DriverID='+FDriverID);
    Params.Add('Password='+FPassword);
    Params.Add('Port='+FPort);
    Params.Add('Server='+FServer);
    Params.Add('User_Name='+FUserName);
    try
      Connected := True;
      Result := True;
      if not AConnected then
        Connected := False;
    except
      raise Exception.Create(Concat('O sistema não pode estabelecer a conexão com o banco de dados.',sLineBreak,
        'Componente: ',Name,sLineBreak,
        'Se o problema persisrir contate o administrador do sistema!'));
    end;
  end;
end;
{$ELSE IFDEF ZEOS}
function TAPPdbConfiguration.SetParamZeos(AConnected : Boolean = False) : Boolean;
begin
  Result := False;
  with TZConnection(FConnection) do
  begin
    Connected := False;
    Database  := FDataBase;
    HostName  := FServer;
    Password  := FPassword;
    Port      := FPort.ToInteger;
    Protocol  := FDriverID;
    User      := FUserName;
    try
      Connected := True;
      Result := True;
      if not AConnected then
        Connected := False;
    except
      raise Exception.Create(Concat('O sistema não pode estabelecer a conexão com o banco de dados.',sLineBreak,
        'Componente: ',Name,sLineBreak,
        'Se o problema persisrir contate o administrador do sistema!'));
    end;
  end;
end;
{$ENDIF}

end.
