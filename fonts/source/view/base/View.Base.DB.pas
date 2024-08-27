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
    procedure ConfigFormPosition;
  public
    { Public declarations }
    FActionState: TActionState;
    FConnMain: TComponent;
    FOrmConnection: IDBConnection;
    FMainTable: TDataSet;
//    FBtnFocused   : TComponent;
//    FCmdWhere     : string;
//    FDesc         : Boolean;
//    FFieldOrder   : string;
//    FGridColumns  : TObjectList<TAPPColumns>;
//    FIdFieldName  : string;
//    FCadID    : string;
//    FCadNAME  : string;
  protected
    { Protected declarations }
    { <View.Base.DB> Metodos que devem ser implementados nos formulários herdados. (override) }
//    procedure ConfigEntidade; virtual;
    procedure ConfigEvents; virtual;
    procedure ConfigFields; virtual;
    procedure ConfigLoadData; virtual;
    procedure CreateDataSet; virtual;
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
    FConnMain := modelConnection.FConnMain;
    FOrmConnection := TConexaoORMBrConnection.New(FConnMain).DBConnection;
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
  Connect;
  CreateDataSet;
  ConfigFormPosition;
//  ConfigEntidade;
  ConfigFields;
  ConfigEvents;
  ConfigLoadData;
  if Self.Owner.ClassName = 'TViewMenu' then
    Self.Constraints.MaxWidth := Self.Width;
end;

procedure TViewBaseDB.OnFormShow;
begin
  //Implementar nos formularios filhos;
end;

//procedure TViewBaseDB.ConfigEntidade;
//begin
//  //Implementar nos formularios filhos;
//end;

procedure TViewBaseDB.ConfigEvents;
begin
  //Implementar nos formularios filhos;
end;

procedure TViewBaseDB.ConfigFields;
begin
  //Implementar nos formularios filhos;
end;

procedure TViewBaseDB.ConfigLoadData;
begin
  //Implementar nos formularios filhos;
end;

procedure TViewBaseDB.ConfigFormPosition;
begin
  if Self.Align <> alNone then
    Exit;
  Self.Left := Round((Screen.Width - Self.Width) / 2);
  var LTop: Integer := Round((Screen.Height - Self.Height) / 2);
  Self.Top := IIf(LTop < 40, 40, LTop);
end;

procedure TViewBaseDB.CreateDataSet;
begin
  try
    FMainTable := TRouterConexao.New.Factory.DataSet.MemTable.AsDataSet;
    datasourceDB.DataSet := FMainTable;
    FMainTable.Active := False;
  except
    on e:Exception do
    begin
      MyMessage.Exception(e,Self.Name,'CreateDataSet');
      Self.Close;
    end;
  end;
end;

procedure TViewBaseDB.CreateSQLMonitor;
begin
  if modelConnection.FSQLMonitor then
  begin
    FOrmConnection.SetCommandMonitor(TCommandMonitor.GetInstance);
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
  OnFormCreate;
end;

procedure TViewBaseDB.FormDestroy(Sender: TObject);
begin
  inherited;
  if Assigned(FMainTable) then FMainTable.Free;
  Self.Close;
end;

procedure TViewBaseDB.FormShow(Sender: TObject);
begin
  inherited;
  OnFormShow;
end;

end.
