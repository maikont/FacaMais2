unit View.Base.DB;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  // OrmBr
  dbebr.factory.interfaces,
  //
  Data.DB,
  Tools4D.Types,
  Tools4D.Router.Conexao,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.ImgList,
  View.Base;

type
  TViewBaseDB = class(TViewBase)
    datasourceDB: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure Connect;
    procedure CreateSQLMonitor;
    procedure ConfigForm;
    procedure ConfigDBCtrls;
  public
    { Public declarations }
    FActionState: TActionState;
    FConnection: IDBConnection;
  protected
    { Protected declarations }
    // <View.Base.DB> inheritance methods (usar override)
    procedure ConfigEvents; virtual;
    procedure ConfigFields; virtual;
    procedure ConfigLoadValues; virtual;
    procedure DoSetFocus; virtual;
    procedure OnFormCreate; virtual;
    procedure OnFormShow; virtual;
  end;

var
  ViewBaseDB: TViewBaseDB;

implementation

uses
  // OrmBr
  ormbr.form.monitor,
  //
  Conexao.ORMBr.Connection,
  Conexao.ORMBr.Container,
  Model.Connection,
  System.MyUtils,
  System.StrUtils,
  Tools4D;

{$R *.dfm}

{ TViewBaseDB }

procedure TViewBaseDB.Connect;
begin
  try
    FConnection := TConexaoORMBrConnection.New(modelConnection.FConnMain).DBConnection;
    CreateSQLMonitor;
  except
    on e:Exception do
    begin
      MyMessage.Exception(e,Self.Name,'Connect');
      Self.Close;
    end;
  end;
end;

procedure TViewBaseDB.OnFormCreate;
begin
  ConfigForm;
  ConfigDBCtrls;
end;

procedure TViewBaseDB.ConfigDBCtrls;
begin
  ConfigFields;
  ConfigEvents;
  ConfigLoadValues;
end;

procedure TViewBaseDB.ConfigForm;
begin
  //Configuração da posição do formulário;
  if Self.Align <> alNone then
    Exit;
  Self.Left := Round((Screen.Width - Self.Width) / 2);
  var LTop: Integer := Round((Screen.Height - Self.Height) / 2);
  Self.Top := IIf(LTop < 40, 40, LTop);
  //Configuração da largura do formuláiro;
  if Self.Owner.ClassName = 'TViewMenu' then
    Self.Constraints.MaxWidth := Self.Width;
end;

procedure TViewBaseDB.CreateSQLMonitor;
begin
  if modelConnection.FSQLMonitor then
  begin
    FConnection.SetCommandMonitor(TCommandMonitor.GetInstance);
    TCommandMonitor.GetInstance.Show;
  end;
end;

procedure TViewBaseDB.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited FormClose(Sender,Action);
end;

procedure TViewBaseDB.FormCreate(Sender: TObject);
begin
  inherited;
  Connect;
  OnFormCreate;
end;

procedure TViewBaseDB.FormDestroy(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TViewBaseDB.FormShow(Sender: TObject);
begin
  inherited;
  OnFormShow;
end;

{$REGION 'inheritance methods'}
procedure TViewBaseDB.OnFormShow;
begin
  //Implementar nas classes herdadas;
end;

procedure TViewBaseDB.ConfigEvents;
begin
  //Implementar nas classes herdadas;
end;

procedure TViewBaseDB.ConfigFields;
begin
  //Implementar nas classes herdadas;
end;

procedure TViewBaseDB.ConfigLoadValues;
begin
  //Implementar nas classes herdadas;
end;

procedure TViewBaseDB.DoSetFocus;
begin
  //Implementar nas classes herdadas;
end;
{$ENDREGION}

end.
