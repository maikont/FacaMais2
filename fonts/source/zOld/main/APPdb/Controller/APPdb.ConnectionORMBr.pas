unit APPdb.ConnectionORMBr;

interface

uses
  {$IFDEF FireDAC}
  dbebr.factory.firedac,
  FireDAC.Comp.Client,
  {$ELSE IFDEF Zeos}
  dbebr.factory.zeos,
  ZConnection,
  {$ENDIF}
  dbebr.factory.interfaces,
  ormbr.dml.generator.firebird,
  ormbr.dml.generator.oracle,
  System.Classes,
  System.SysUtils;

type
  iAPPdbConnectionORMBr = interface
    ['{DB30E57A-8ECA-4CDE-8463-CDE9E3309F5A}']
    function ORMBrConnection : IDBConnection;
  end;

  TAPPdbConnectionORMBr = class(TInterfacedObject, iAPPdbConnectionORMBr)
  private
  { Private declarations }
    FConnection : TComponent;
    FDriverName : TDriverName;
    function DriverNames : TArray<string>;
    function GetDriverID : string;
    function GetDriverName: TDriverName;
  public
  { Public declarations }
    constructor Create(AConnection : TComponent);
    destructor Destroy; override;
    class function New(const AConnection : TComponent) : iAPPdbConnectionORMBr;
  { declarations of iAPPdbConnectionORMBr }
    function ORMBrConnection : IDBConnection;
  protected
  { Protected declarations }
  end;

implementation

uses
  System.StrUtils;

{ TAPPdbConnectionORMBr }

constructor TAPPdbConnectionORMBr.Create(AConnection : TComponent);
begin
  FConnection := AConnection;
  FDriverName := GetDriverName;
end;

destructor TAPPdbConnectionORMBr.Destroy;
begin

  inherited;
end;

function TAPPdbConnectionORMBr.DriverNames: TArray<string>;
begin
  SetLength(Result, 5);
  Result[0] := 'fb';
  Result[1] := 'firebird';
  Result[2] := 'mysql';
  Result[3] := 'sqlite';
  Result[4] := 'oracle';
end;

function TAPPdbConnectionORMBr.GetDriverID: string;
begin
  Result := '';
  {$IFDEF FireDAC}
  Result := TFDConnection(FConnection).DriverName;
  {$ELSE IFDEF Zeos}
  Result := TZConnection(FConnection).Protocol;
  {$ENDIF}
end;

function TAPPdbConnectionORMBr.GetDriverName : TDriverName;
var
  LDriverID : string;
  LDriverName : TArray<string>;
begin
  Result := dnFirebird;
  LDriverID := LowerCase(GetDriverID);
  LDriverName := DriverNames;
  if LDriverID = '' then
  begin
    case IndexStr(LDriverID, LDriverName) of
      0, 1: Result := dnFirebird;
      2: Result := dnMySQL;
      3: Result := dnSQLite;
      4: Result := dnOracle;
    end;
  end;
end;

class function TAPPdbConnectionORMBr.New(const AConnection : TComponent) : iAPPdbConnectionORMBr;
begin
  Result := Self.Create(AConnection);
end;

function TAPPdbConnectionORMBr.ORMBrConnection: IDBConnection;
begin
  {$IFDEF FireDAC}
  Result := TFactoryFireDAC.Create(FConnection, FDriverName);
  {$ELSE IFDEF Zeos}
  Result := TFactoryZeos.Create(FConnection, FDriverName);
  {$ENDIF}
end;

end.
