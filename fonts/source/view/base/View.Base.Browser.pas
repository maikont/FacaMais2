unit View.Base.Browser;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Data.DB,
  Model.Entidade.Interfaces,
  System.Classes,
  System.Generics.Collections,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Unitool.Component.Column,
  Unitool.Search.Classes,
  Unitool.Search.Interfaces,
  Vcl.Buttons,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.DBGrids,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Grids,
  Vcl.ImgList,
  Vcl.StdCtrls,
  View.Base;

type
  iViewBaseBrowser = interface
  ['{974C2A17-D471-477F-869A-C54CE47F902D}']
    function Browser(AUSBrowse: TUSBrowser): Boolean;
  end;

  TViewBaseBrowser = class(TViewBase, iViewBaseBrowser)
    buttonCancelar: TBitBtn;
    buttonConfirmar: TBitBtn;
    buttonPesquisar: TBitBtn;
    checkboxAtivos: TCheckBox;
    comboboxColunas: TComboBox;
    datasourceBrowser: TDataSource;
    dbgridBrowser: TDBGrid;
    editConteudo: TEdit;
    groupBrowser: TGroupBox;
    labelContendo: TLabel;
    labelPesquisaPor: TLabel;
    labelRecordCount: TLabel;
    labelRecordCountTitle: TLabel;
    panelLine01: TPanel;
    panelStatus: TPanel;
    procedure buttonCancelarClick(Sender: TObject);
    procedure buttonConfirmarClick(Sender: TObject);
    procedure buttonPesquisarClick(Sender: TObject);
    procedure dbgridBrowserDblClick(Sender: TObject);
    procedure dbgridBrowserKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbgridBrowserTitleClick(Column: TColumn);
    procedure editConteudoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FDesc: Boolean;
    FIndexFieldNames: string;
    FMappingTable: iUSearchMappingTable;
    FQuery: TDataSet;
    FUSBrowser: TUSBrowser;
    FSQLMonitor: Boolean;
    FTextFixedWhere: string;
    FTextSelecter: string;
    function CmdSelecter: string;
    function CmdWhere: string;
    function ConfigConnection(AUSBrowse: TUSBrowser): Boolean;
    function GetFilterColumn(AColumnCaption: string): string;
    procedure ConfigColumns;
    procedure ConfigForm;
    procedure LoadFilterColumns;
    procedure Search;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent; ASQLMonitor: Boolean=False); overload;
    class function Start(AOwner: TComponent; ASQLMonitor: Boolean=False): iViewBaseBrowser;
    function Browser(AUSBrowse: TUSBrowser): Boolean;
  end;

var
  ViewBaseBrowser: TViewBaseBrowser;

implementation

uses
  App.Manager,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Search.Mapping,
  Unitool.Search.Types;

{$R *.dfm}

{ TViewBaseBrowser }

function TViewBaseBrowser.Browser(AUSBrowse: TUSBrowser): Boolean;
begin
  Result := False;
  FUSBrowser := AUSBrowse;
  if (not Assigned(AUSBrowse)) or (not ConfigConnection(AUSBrowse)) then
  begin
    Manager.NewMessage.Error('Procurar','A classe de pesquisa não foi instanciada ou a conexão com o banco de dados falhou!');
    Exit;
  end;
  try
    ConfigForm;
    Result := (Self.ModalResult = mrOk);
    try
      if Result then
        AUSBrowse.OutValue_CODE := FQuery.FieldByName(FMappingTable.ColumnCode).AsString;
    except
      Result := False;
    end;
  finally
    FreeObject(FQuery);
  end;
end;

procedure TViewBaseBrowser.buttonCancelarClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TViewBaseBrowser.buttonConfirmarClick(Sender: TObject);
begin
  Self.ModalResult := mrOk;
end;

procedure TViewBaseBrowser.buttonPesquisarClick(Sender: TObject);
begin
  Search;
end;

function TViewBaseBrowser.CmdSelecter: string;
begin
  Result := FTextSelecter;
  if Result = '' then
  begin
    Manager.NewMessage.Error('CmdSelecter','Não foi possível carregar os dados da tabela, o script de consulta está em branco.');
    Exit;
  end;
  Result := Result +sLineBreak +CmdWhere;
end;

function TViewBaseBrowser.CmdWhere: string;
begin
  // FTextFixedWhere é a condicao que nunca muda, independente dos valores que
  // o usuário irá digitar em tela.
  Result := FTextFixedWhere;
  // Se o campo de filtro estiver vazio, sai do método e a consulta vai trazer todos
  // os registros da tabela, a não ser que a variavel FTextFixedWhere tenha algum valor.
  if editConteudo.Text = '' then
    Exit;
  // Monta o restante da instrução de acordo com as configurações do usuáiro.
  if comboboxColunas.Text <> 'Qualquer parte' then
    Result := IfThen(Result='','',sLineBreak) +GetFilterColumn(comboboxColunas.Text)
              +' CONTAINING ' +QuotedStr(UpperCase(editConteudo.Text))
  else
    Result := IfThen(Result='','',sLineBreak) +FMappingTable.WhereDinamic(editConteudo.Text,waWhere);
  // insere a instrução no inicio da condição
  Result := IfThen(Result='','','     WHERE ' +Result);
end;

procedure TViewBaseBrowser.ConfigColumns;
begin
  UComponent.DBGrid(dbgridBrowser).CreateColumns(FMappingTable.Columns);
end;

function TViewBaseBrowser.ConfigConnection(AUSBrowse: TUSBrowser): Boolean;
begin
  Result := False;
  if not Assigned(AUSBrowse.Connection) then
    Abort;
  try
    FQuery := UNodusDB.Factory.DataSet.Query(AUSBrowse.Connection).AsDataSet;
    datasourceBrowser.DataSet := FQuery;
    dbgridBrowser.DataSource := datasourceBrowser;
    Result := True;
  except
    on e:Exception do UMessage(FUSBrowser.Background).Exception(e,Self.Name,'ConfigConnection');
  end;
end;

procedure TViewBaseBrowser.ConfigForm;
begin
  //-------------------------------------------------------------------
  // Configura formulario
  Self.Caption := '[Procurar] ' +FUSBrowser.Caption;
  //-------------------------------------------------------------------
  // Cria os objetos da tabela
  FMappingTable := TUSearchMappingTable.New(FUSBrowser.Table);
//  FColumns := FMappingTable.Columns(False);
  FIndexFieldNames := FMappingTable.IndexFieldNames;
  //-------------------------------------------------------------------
  // Mapeia as variaveis globais
  FTextSelecter := FMappingTable.Selecter;
  FTextFixedWhere := FMappingTable.WhereFixed(waWhere);
  //-------------------------------------------------------------------
  // Configura componentes do formulario
  ConfigColumns;
  LoadFilterColumns;

  Self.ShowModal;
end;

constructor TViewBaseBrowser.Create(AOwner: TComponent; ASQLMonitor: Boolean=False);
begin
  FSQLMonitor := ASQLMonitor;
  inherited Create(AOwner);
end;

procedure TViewBaseBrowser.dbgridBrowserDblClick(Sender: TObject);
begin
  Self.ModalResult := mrOk;
end;

procedure TViewBaseBrowser.dbgridBrowserKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    Self.ModalResult := mrOk;
end;

procedure TViewBaseBrowser.dbgridBrowserTitleClick(Column: TColumn);
begin
  try
    Screen.Cursor := crHourGlass;
    FQuery.DisableControls;
    UComponent.DBGrid(dbgridBrowser).OnTitleClick(Column,FIndexFieldNames,FDesc);
  finally
    FQuery.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

procedure TViewBaseBrowser.editConteudoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    Search;
end;

procedure TViewBaseBrowser.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_ESCAPE: Self.Close;
    VK_F9: editConteudo.SetFocus;
  end;
end;

procedure TViewBaseBrowser.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //    NAO APAGAR:
  //  Este método não precisa executar nenhuma função. Ele está aqui para que o
  //  método da classe pai não seja invocado;
end;

procedure TViewBaseBrowser.FormShow(Sender: TObject);
begin
  inherited;
  UComponent.DBGrid(dbgridBrowser).ResizeColumns;
  editConteudo.SetFocus;
end;

function TViewBaseBrowser.GetFilterColumn(AColumnCaption: string): string;
var
  i: Integer;
begin
  Result := '';
  if AColumnCaption = '' then
    Exit;
  for i := 0 to Pred(FUSBrowser.Table.Columns.Count) do
    if FUSBrowser.Table.Columns[i].TitleCaption = AColumnCaption then
    begin
      Result := FUSBrowser.Table.Columns[i].FieldName;
      Break;
    end;
end;

procedure TViewBaseBrowser.LoadFilterColumns;
var
  i: Integer;
begin
  if FUSBrowser.Table.Columns.Count = 0 then
    Exit;
  with comboboxColunas do
  begin
    Items.Clear;
    Items.Add('Qualquer parte');
    for i := 0 to Pred(FUSBrowser.Table.Columns.Count) do
      Items.Add(FUSBrowser.Table.Columns.Items[i].TitleCaption);
    ItemIndex := 0;
  end;
end;

procedure TViewBaseBrowser.Search;
begin
  if not Assigned(FQuery) then
  begin
    Manager.NewMessage.Error(Self.Caption,'Não foi possível carregar os dados da tabela '
      +'pois o componente DataSet não foi instanciado.');
    Exit;
  end;
  try
    Screen.Cursor := crHourGlass;
    FQuery.DisableControls;
    if not UNodusDB.Manager.DataSet(FQuery).Open(CmdSelecter,FSQLMonitor) then
      labelRecordCount.Caption := ''
    else
    begin
      UNodusDB.Manager.DataSet(FQuery).IndexFieldName(FMappingTable.IndexFieldNames);
      labelRecordCount.Caption := FQuery.RecordCount.ToString;
      UComponent.DBGrid(dbgridBrowser).ResizeColumns;
      dbgridBrowser.SetFocus;
    end;
  finally
    FQuery.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

class function TViewBaseBrowser.Start(AOwner: TComponent; ASQLMonitor: Boolean=False): iViewBaseBrowser;
begin
  Result := Self.Create(AOwner,ASQLMonitor);
end;

end.
