unit View.Base.Browser;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base, System.ImageList, Vcl.ImgList,
  Vcl.StdCtrls, Data.DB, Vcl.ComCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls,
  Vcl.Buttons, Model.Entidade.Interfaces, Search.Classes, Search.Interfaces, System.Generics.Collections, Tools4D.Component.Column;

type
  iViewBaseBrowser = interface
  ['{974C2A17-D471-477F-869A-C54CE47F902D}']
    function Browse(ASBrowse: TSBrowse): string;
  end;

  TViewBaseBrowser = class(TViewBase, iViewBaseBrowser)
    groupBrowser: TGroupBox;
    panelLine01: TPanel;
    dbgridBrowser: TDBGrid;
    StatusBar1: TStatusBar;
    labelPesquisaPor: TLabel;
    labelContendo: TLabel;
    checkboxAtivos: TCheckBox;
    comboboxColunas: TComboBox;
    editConteudo: TEdit;
    buttonPesquisar: TBitBtn;
    buttonConfirmar: TBitBtn;
    buttonCancelar: TBitBtn;
    datasourceBrowser: TDataSource;
  private
    { Private declarations }
    FSBrowse: TSBrowse;
    FMappingTable: iSMappingTable;
    FVisibleColumns: TObjectList<TT4DColumn>;
    function ConfigConnection: Boolean;
    function CmdSQL: string;
    procedure ConfigForm;
  public
    { Public declarations }
    class function Start(AOwner: TComponent): iViewBaseBrowser;
    function Browse(ASBrowse: TSBrowse): string;
  end;

var
  ViewBaseBrowser: TViewBaseBrowser;

implementation

uses
  Tools4D.Router;

{$R *.dfm}

{ TViewBaseBrowser }

function TViewBaseBrowser.Browse(ASBrowse: TSBrowse): string;
begin
  Result := '';
  FSBrowse := ASBrowse;
  if (not Assigned(FSBrowse)) or (not ConfigConnection) then
  begin
    MessageBox.Error('[Procurar]',
      'A classe de pesquisa não foi instanciada ou a conexão com o banco de dados falhou!');
    Exit;
  end;
  try
    ConfigForm;
    if (Self.ModalResult = mrOk) then
    begin
      Result := ''; //implementar query
    end;
  finally

  end;
end;

function TViewBaseBrowser.CmdSQL: string;
begin

end;

function TViewBaseBrowser.ConfigConnection: Boolean;
begin

end;

procedure TViewBaseBrowser.ConfigForm;
begin

end;

class function TViewBaseBrowser.Start(AOwner: TComponent): iViewBaseBrowser;
begin
  Result := Self.Create(AOwner);
end;

end.
