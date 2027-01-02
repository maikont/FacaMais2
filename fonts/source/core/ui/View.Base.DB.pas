unit View.Base.DB;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Controller.Interfaces,
  Data.DB,
  dbebr.factory.interfaces,
  Model.Entidade.Interfaces,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Unitool.Base.Types,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.ImgList,
  Vcl.StdCtrls,
  View.Base;

type
  TViewBaseDB = class(TViewBase)
    datasourceDB: TDataSource;
    panelbarCadastro: TPanel;
    labelStbarCadastro: TLabel;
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
    procedure ConfigFieldRequired;
  public
    { Public declarations }
    FActionState: TActionState;
    FConnection: IDBConnection;
  protected
    { Protected declarations }
    // <View.Base.DB> inheritance methods (usar override)
    procedure ConfigDefaultValues; virtual;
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
  App.Manager,
  Model.Connection,
  ormbr.form.monitor,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.NodusDB.ORMBr.Connection,
  Unitool.NodusDB.ORMBr.Container;

{$R *.dfm}

{ TViewBaseDB }

procedure TViewBaseDB.Connect;
begin
  try
    FConnection := TUNodusDBORMBrConnection.New(modelConnection.FConnMain).DBConnection;
    CreateSQLMonitor;
  except
    on e:Exception do
    begin
      Manager.NewMessage.Exception(e,Self.Name,'Connect');
      Self.Close;
    end;
  end;
end;

procedure TViewBaseDB.OnFormCreate;
begin
  ConfigForm;
  ConfigDBCtrls;
end;

procedure TViewBaseDB.OnFormShow;
begin
  //    Método implementado na classe herdada;
end;

procedure TViewBaseDB.ConfigDBCtrls;
begin
  ConfigFields;
  ConfigFieldRequired;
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

procedure TViewBaseDB.ConfigLoadValues;
begin
  //    Método implementado na classe herdada;
end;

procedure TViewBaseDB.CreateSQLMonitor;
begin
  if modelConnection.FSQLMonitor then
  begin
    FConnection.SetCommandMonitor(TCommandMonitor.GetInstance);
    TCommandMonitor.GetInstance.Show;
  end;
end;

procedure TViewBaseDB.DoSetFocus;
begin
  //    Método implementado na classe herdada;
  //todo: Implementar método que verifica se um componente com determinado nome existe e executa o setfocus nele.
end;

procedure TViewBaseDB.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited FormClose(Sender,Action);
end;

procedure TViewBaseDB.FormCreate(Sender: TObject);
begin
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

procedure TViewBaseDB.ConfigDefaultValues;
begin
  //    Método implementado na classe herdada;
end;

procedure TViewBaseDB.ConfigEvents;
begin
  //    Método implementado na classe herdada;
end;

procedure TViewBaseDB.ConfigFieldRequired;
begin
  for var i := 0 to Pred(Self.ComponentCount) do
    if (Self.Components[i].InheritsFrom(TComponent)) and
       (flRequired in FieldFlag(Self.Components[i].Tag))
    then
      UComponent.Custom.SetColor(Self.Components[i],clInfoBk);
end;

procedure TViewBaseDB.ConfigFields;
begin
  //    Método implementado na classe herdada;
end;

end.
