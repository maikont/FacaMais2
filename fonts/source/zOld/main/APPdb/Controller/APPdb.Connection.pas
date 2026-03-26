unit APPdb.Connection;

interface

uses
  {$IFDEF FireDAC}
  APPdb.Firedac.Connection,
  {$ELSE IFDEF Zeos}
  APPdb.Zeos.Connection,
  {$ENDIF}
  APPdb.Interfaces,
  APPdb.Factory.Connection,
  System.SysUtils,
  APPdb.Utils;

type
  iAPPdbConnection = interface
    ['{CC18FF90-3E02-424D-855E-317AE2C12DAD}']
    function Connect : iConnection; overload;
    function Connect(const Connect : Boolean) : iConnection; overload;
  end;

  TAPPdbConnection = class(TInterfacedObject, iAPPdbConnection)
  private
  { private declarations }
    FIniFile : string;
    FBanco : string;
  public
  { public declarations }
    constructor Create(const Banco : string);
    destructor Destroy; override;
    class function New(const Banco : string) : iAPPdbConnection;
  { iAPPdbConnection declarations  }
    function Connect : iConnection; overload;
    function Connect(const Connected : Boolean) : iConnection; overload;
  end;

implementation

{ TAPPdbConnection }

function TAPPdbConnection.Connect: iConnection;
begin
  Result := Connect(False);
end;

constructor TAPPdbConnection.Create(const Banco : string);
begin
  FBanco := Banco;
  FIniFile := ExtractFilePath(ParamStr(0))+'lib\conexao.ini';
  if not FileExists(FIniFile) then
    raise Exception.Create('Arquivo ini não localizado em: ' + FIniFile);
end;

destructor TAPPdbConnection.Destroy;
begin

  inherited;
end;

function TAPPdbConnection.Connect(const Connected : Boolean) : iConnection;
begin
  Result := TAPPdbFactoryConnection.New
              .Connection
                .Param
                  .DataBase(ReadIni(FIniFile, FBanco, 'DataBase'))
                  .UserName(ReadIni(FIniFile, FBanco, 'UserName'))
                  .Password(ReadIni(FIniFile, FBanco, 'Password'))
                  .DriverID(ReadIni(FIniFile, FBanco, 'DriverID'))
                  .DLL(ReadIni(FIniFile, FBanco, 'DLL'))
                  .SQLDialect(ReadIni(FIniFile, FBanco, 'SQLDialect'))
                  .Server(ReadIni(FIniFile, FBanco, 'Server'))
                  .Port(ReadIni(FIniFile, FBanco, 'Port'))
                .EndParamentros
              .Connect(Connected);
end;

class function TAPPdbConnection.New(const Banco : string) : iAPPdbConnection;
begin
  Result := Self.Create(Banco);
end;

end.
