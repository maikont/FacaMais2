unit Model.Connection;

interface

uses
  System.Classes,
  System.SysUtils;

type
  TCompConnection = (ccNull,ccMain,ccQuery);

  TmodelConnection = class(TDataModule)
  private
    { Private declarations }
    function Connect: Boolean;
    function ConnectDataBase: Boolean;
    function ConnectUser: Boolean;
    function IniFilePath: string;
    procedure CreateConnectionComponent;
    procedure CreateViewLogin;
    procedure DestroyViewLogin;
  public
    { Public declarations }
    FConnected: Boolean;
    FConnMain: TComponent;
    FConnQuery: TComponent;
    FDataBaseName: string;
    FPassword: string;
    FUserName: string;
    FSQLMonitor: Boolean;
    constructor Create(AOwner:TComponent); override;
    destructor Destroy; override;
    function LoginSystem: Boolean;
  end;

var
  modelConnection: TmodelConnection;

implementation

uses
  System.MyUtils,
  Tools4D,
  Tools4D.Router,
  Vcl.Controls,
  Vcl.Forms,
  View.Login;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TmodelConnection }

function TmodelConnection.Connect: Boolean;
begin
  Result := ConnectDataBase;
  if not Result then
    Exit;
  Result := ConnectUser;
end;

function TmodelConnection.ConnectDataBase: Boolean;
begin
  Result := Conexao.Param.Connection(FConnMain,IniFilePath,FDataBaseName).SetParam;
  if not Result then
  begin
    MyMessage.Error('Conecatar com o banco de dados.',
      Concat('Não foi possível estabelecer uma conexão com o banco de dados.',sLineBreak,
             'Verifique se os parâmetros de conexão estão corretos.'));
    Exit;
  end;
  Conexao.Param.Connection(FConnQuery,IniFilePath,FDataBaseName).SetParam;
  FConnected := Result;
end;

function TmodelConnection.ConnectUser: Boolean;
begin
  Result := True;
end;

constructor TmodelConnection.Create(AOwner:TComponent);
begin
  inherited Create(AOwner);
  CreateConnectionComponent;
  if LoginSystem then
    DestroyViewLogin
  else
    Application.Terminate;
end;

procedure TmodelConnection.CreateConnectionComponent;
begin
  FConnMain   := Conexao.Factory.Connection.Component;
  FConnQuery  := Conexao.Factory.Connection.Component;
end;

procedure TmodelConnection.CreateViewLogin;
begin
  ViewLogin := TViewLogin.Create(Application,IniFilePath);
end;

destructor TmodelConnection.Destroy;
begin
  FreeObject(FConnMain);
  FreeObject(FConnQuery);
  inherited;
end;

procedure TmodelConnection.DestroyViewLogin;
begin
  FreeObject(ViewLogin);
end;

function TmodelConnection.IniFilePath: string;
begin
  Result := Concat(ExtractFileDir(ParamStr(0)),'\lib\conexao.ini');
end;

function TmodelConnection.LoginSystem: Boolean;
var
  LResultLogin: Boolean;
begin
  Result := False;
  LResultLogin := False;
  ///  verifica se o arquivo de conexao existe.
  ///  se não existir interrompe o procedimento de login.
  if not FileExists(IniFilePath) then
  begin
    MyMessage.Error('Login',Concat('O arquivo de conexão não foi encontrado: ',sLineBreak,IniFilePath));
    Exit;
  end;
  ///  Cria o formulario e executa o procedimento de login do sistema.
  CreateViewLogin;
  while not LResultLogin do
  begin
    if ViewLogin.DoLogin(FDataBaseName,FUserName,FPassword) then
    begin
      try
        Screen.Cursor := crHourGlass;
        if (not Connect) then
          Continue
        else
        begin
          Result := True;
          LResultLogin := True;
        end;
      finally
        Screen.Cursor := crDefault;
      end;
    end
    else
      LResultLogin := True;
  end;
  if Result then DeleteFile(ExtractFileDir(ParamStr(0)) +'\FacaMaisV2_MemoryManager_EventosLog.txt');
end;

end.
