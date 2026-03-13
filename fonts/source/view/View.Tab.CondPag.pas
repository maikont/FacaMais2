unit View.Tab.CondPag;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Data.DB,
  System.Actions,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.ActnList,
  Vcl.Buttons,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.DBCtrls,
  Vcl.DBGrids,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Grids,
  Vcl.ImgList,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,
  View.Base.DB.Cad;

type
  TViewTabCondPag = class(TViewBaseDBCad)
    buttonDiasAdd: TBitBtn;
    buttonDiasDel: TBitBtn;
    datasourceDBdias: TDataSource;
    dbcheckboxCOMPRA: TDBCheckBox;
    dbcheckboxVENDA: TDBCheckBox;
    dbeditDIAS: TDBEdit;
    dbeditNOME: TDBEdit;
    dbeditPERCENTUAL: TDBEdit;
    dbgridParcelas: TDBGrid;
    groupCadastro: TGroupBox;
    groupParcelas: TGroupBox;
    labelDescricao: TLabel;
    labelDias: TLabel;
    labelPercentual: TLabel;
    panelCadastroA: TPanel;
    panelCadastroA1: TPanel;
    panelParcelasA: TPanel;
    tabCadastro: TTabSheet;
  private
    { Private declarations }
  public
    { Public declarations }
  protected
    { Protected declarations }
    procedure OnFormCreate; override;
    procedure ConfigFields; override;
    procedure DoSetFocus; override;
  end;

var
  ViewTabCondPag: TViewTabCondPag;

implementation

uses
  Controller.Cad.Comum,
  Controller.Tab.CondPag,
  Model.Entidade.CondPag,
  Helper,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCondPagamento }

procedure TViewTabCondPag.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditNOME,[flRequired])
    .Field(dbcheckboxVENDA)
    .Field(dbcheckboxCOMPRA);
  UNodusDB.Manager.DataSource(datasourceDBDias)
    .Field(dbeditDIAS)
    .Field(dbeditPERCENTUAL);
end;

procedure TViewTabCondPag.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewTabCondPag.OnFormCreate;
begin
  FModelEntidade := TModelCondPagto.New(FConnection);
  FControllerCad := TControllerCadCondPagto.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewTabCondPag);

finalization
  UnRegisterClass(TViewTabCondPag);

end.
