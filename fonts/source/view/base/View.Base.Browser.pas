unit View.Base.Browser;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base, System.ImageList, Vcl.ImgList,
  Vcl.StdCtrls, Data.DB, Vcl.ComCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls,
  Vcl.Buttons, Model.Entidade.Interfaces;

type
  TViewBaseBrowser = class(TViewBase)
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
    FModelEntidade: iModelEntidade;
  public
    { Public declarations }
  end;

var
  ViewBaseBrowser: TViewBaseBrowser;

implementation

{$R *.dfm}

end.
