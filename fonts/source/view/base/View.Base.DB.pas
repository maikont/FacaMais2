unit View.Base.DB;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  // OrmBr
  dbebr.factory.interfaces,
  //
  Controller.Interfaces,
  Data.DB,
  Model.Entidade.Interfaces,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Tools4D.Router.Conexao,
  Tools4D.Types,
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
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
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
  // OrmBr
  ormbr.form.monitor,
  //
  Conexao.ORMBr.Connection,
  Conexao.ORMBr.Container,
  Model.Connection,
  System.MyUtils,
  System.StrUtils,
  Tools4D,
  Tools4D.Router;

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

procedure TViewBaseDB.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
//  case Key of
//    VK_ESCAPE:
//    with ViewMain do
//    begin
//      if CanCloseForm(Self.Caption,Self.Tag) then
//      begin
//        if Component.ChromeTab(tabPrincipal).TabDestroy(tabPrincipal.ActiveTab) then
//          Component.CardPanel(cardpanelPrincipal).CardDestroy(Self.Caption);
//      end;
//    end;
//  end;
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

procedure TViewBaseDB.ConfigDefaultValues;
begin
  //Implementar nas classes herdadas;
end;

procedure TViewBaseDB.ConfigEvents;
begin
  //Implementar nas classes herdadas;
end;

procedure TViewBaseDB.ConfigFieldRequired;
begin
  for var i := 0 to Pred(Self.ComponentCount) do
    if (Self.Components[i].InheritsFrom(TComponent)) and
       (flRequired in FieldFlag(Self.Components[i].Tag))
    then
      Component.Custom.SetColor(Self.Components[i],clInfoBk);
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
