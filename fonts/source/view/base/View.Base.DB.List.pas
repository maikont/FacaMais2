unit View.Base.DB.List;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Data.DB,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.Buttons,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.DBGrids,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Grids,
  Vcl.Imaging.pngimage,
  Vcl.ImgList,
  Vcl.StdCtrls,
  View.Base.DB;

type
  TViewBaseList = class(TViewBaseDB)
    panelFiltro: TPanel;
    panelFiltroToolBar: TPanel;
    imageFiltroBtnExpand: TImage;
    labelFiltroExpand: TLabel;
    imageFiltroBtnCollapsed: TImage;
    groupboxFiltros: TGroupBox;
    panelBtnPesquisar: TPanel;
    btnPesquisar: TSpeedButton;
    dbgridList: TDBGrid;
    panelLine: TPanel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ViewBaseList: TViewBaseList;

implementation

{$R *.dfm}

end.
