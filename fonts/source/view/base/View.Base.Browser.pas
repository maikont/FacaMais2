unit View.Base.Browser;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Data.DB,
  Model.Entidade.Interfaces,
  Search.Classes,
  Search.Interfaces,
  System.Classes,
  System.Generics.Collections,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Tools4D.Component.Column,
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
    function Browse(ASBrowse: TSBrowse): Boolean;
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FTextSelecter: string;
    FTextFixedWhere: string;
    FColumns: TObjectList<TT4DColumn>;
    FDesc: Boolean;
    FIndexFieldNames: string;
    FMappingTable: iSMappingTable;
    FQuery: TDataSet;
    FSBrowse: TSBrowse;
    function CmdSelecter: string;
    function CmdWhere: string;
    function ConfigConnection: Boolean;
    function GetFilterColumn(AColumnCaption: string): string;
    procedure ConfigColumns;
    procedure ConfigForm;
    procedure LoadFilterColumns;
    procedure Search;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    class function Start(AOwner: TComponent): iViewBaseBrowser;
    function Browse(ASBrowse: TSBrowse): Boolean;
  end;

var
  ViewBaseBrowser: TViewBaseBrowser;

implementation

uses
  Controller.Base.Browser,
  Search.Mapping,
  Conexao.Factory,
  System.MyUtils,
  Search.Types,
  Tools4D,
  Tools4D.Router, System.StrUtils;

{$R *.dfm}

{ TViewBaseBrowser }

function TViewBaseBrowser.Browse(ASBrowse: TSBrowse): Boolean;
begin
  Result := False;
  FSBrowse := ASBrowse;
  if (not Assigned(FSBrowse)) or (not ConfigConnection) then
  begin
    MessageBox.Error('[Procurar]',
      'A classe de pesquisa não foi instanciada ou a conexão com o banco de dados falhou!');
    Exit;
  end;
  try
    ConfigForm;
    Result := (Self.ModalResult = mrOk);
    try
      if Result then
        FSBrowse.OutValue_CODE := FQuery.FieldByName(FMappingTable.ColumnCode).AsString;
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
var
  LWhere: string;
begin
  Result := FTextSelecter;
  if Result = '' then
  begin
    MyMessage.Error(Self.Caption,'Não foi possível carregar os dados da tabela, '
      +'o script de consulta está em branco.');
    Exit;
  end;
  //filtros fixos:
  Result := Result +IfThen(FTextFixedWhere<>'',FTextFixedWhere,'');
  //filtros dinamicos:
  if editConteudo.Text <> '' then
  begin
    if FTextFixedWhere = '' then
      Result := Result +FMappingTable.WhereDinamic(editConteudo.Text,waWhere)
    else
      Result := Result +FMappingTable.WhereDinamic(editConteudo.Text,waAnd);
  end;

  ShowMessage(Result);
end;

function TViewBaseBrowser.CmdWhere: string;
begin
  Result := '';
  if editConteudo.Text = '' then
    Exit;
  Result := ' WHERE ';
  if comboboxColunas.Text <> 'Qualquer parte' then
    Result := Result +sLineBreak +GetFilterColumn(comboboxColunas.Text) +' CONTAINING '
      +QuotedStr(editConteudo.Text)
  else

end;

procedure TViewBaseBrowser.ConfigColumns;
begin
  Component.DBGrid(dbgridBrowser).CreateColumns(FColumns);
end;

function TViewBaseBrowser.ConfigConnection: Boolean;
begin
  Result := False;
  if not Assigned(FSBrowse.Connection) then
    Abort;
  try
    FQuery := TConexaoFactory.New.DataSet.Query(FSBrowse.Connection).AsDataSet;
    datasourceBrowser.DataSet := FQuery;
    dbgridBrowser.DataSource := datasourceBrowser;
    Result := True;
  except
    on e:Exception do
      MessageBox(FSBrowse.Background).Exception(e,Self.Name,'ConfigConnection');
  end;
end;

procedure TViewBaseBrowser.ConfigForm;
begin
  //-------------------------------------------------------------------
  // Configura formulario
  Self.Caption := '[Procurar] ' +FSBrowse.Caption;
  //-------------------------------------------------------------------
  // Cria os objetos da tabela
  FMappingTable := TSMappingTable.New(FSBrowse.Table);
  FColumns := FMappingTable.Columns(False);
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

constructor TViewBaseBrowser.Create(AOwner: TComponent);
begin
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
    Component.DBGrid(dbgridBrowser).OnTitleClick(Column,FIndexFieldNames,FDesc);
    //executa a ordenacao do dataset de acordo com os parametros definos
    DataBase.DataSet(FQuery).IndexFiledName(FIndexFieldNames,FDesc);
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

procedure TViewBaseBrowser.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FColumns.Free;

  inherited;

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
  // este método foi implementado para que o mesmo método da classe pai
  // não seja invocado;
end;

procedure TViewBaseBrowser.FormShow(Sender: TObject);
begin
  inherited;
  TControllerViewBrowser.New.ConfigColumnsWidth(dbgridBrowser,Self.Width);
  editConteudo.SetFocus;
end;

function TViewBaseBrowser.GetFilterColumn(AColumnCaption: string): string;
begin
  Result := '';
  if AColumnCaption = '' then
    Exit;
  for var i := 0 to Pred(FColumns.Count) do
    if FColumns[i].TitleCaption = AColumnCaption then
    begin
      Result := FColumns[i].FieldName;
      Break;
    end;
end;

procedure TViewBaseBrowser.LoadFilterColumns;
begin
  if FColumns.Count = 0 then
    Exit;
  with comboboxColunas do
  begin
    Items.Clear;
    Items.Add('Qualquer parte');
    for var i := 0 to Pred(FColumns.Count) do
      Items.Add(FColumns.Items[i].TitleCaption);
    ItemIndex := 0;
  end;
end;

procedure TViewBaseBrowser.Search;
begin
  if not Assigned(FQuery) then
  begin
    MyMessage.Error(Self.Caption,'Não foi possível carregar os dados da tabela, '
      +'o componente DataSet não foi instanciado.');
    Exit;
  end;
  try
    Screen.Cursor := crHourGlass;
    FQuery.DisableControls;
    if not Database.DataSet(FQuery).Open(CmdSelecter) then
      labelRecordCount.Caption := ''
    else
    begin
      Database.DataSet(FQuery).IndexFiledName(FMappingTable.IndexFieldNames);
      labelRecordCount.Caption := FQuery.RecordCount.ToString;
      TControllerViewBrowser.New.ConfigColumnsWidth(dbgridBrowser,Self.Width);
    end;
  finally
    FQuery.EnableControls;
    Screen.Cursor := crDefault;
  end;
end;

class function TViewBaseBrowser.Start(AOwner: TComponent): iViewBaseBrowser;
begin
  Result := Self.Create(AOwner);
end;

end.
