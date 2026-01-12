unit View.CadTab.CondPagamento;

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
  TViewCadTabCondPagamento = class(TViewBaseDBCad)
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
  ViewCadTabCondPagamento: TViewCadTabCondPagamento;

implementation

uses
  Controller.Cad.Comum,
  Controller.Cad.CondPagto,
  Model.Entidade.CondPagto,
  Helper,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCondPagamento }

procedure TViewCadTabCondPagamento.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditNOME,[flRequired])
    .Field(dbcheckboxVENDA)
    .Field(dbcheckboxCOMPRA);
  UNodusDB.Manager.DataSource(datasourceDBDias)
    .Field(dbeditDIAS)
    .Field(dbeditPERCENTUAL);
end;

procedure TViewCadTabCondPagamento.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewCadTabCondPagamento.OnFormCreate;
begin
  FModelEntidade := TModelCondPagto.New(FConnection);
  FControllerCad := TControllerCadCondPagto.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadTabCondPagamento);

finalization
  UnRegisterClass(TViewCadTabCondPagamento);

end.
