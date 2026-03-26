unit View.Base.DB.List;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB, Vcl.StdCtrls,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls, Vcl.Buttons, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.ComCtrls, System.ImageList, Vcl.ImgList;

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
    stbarList: TStatusBar;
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
