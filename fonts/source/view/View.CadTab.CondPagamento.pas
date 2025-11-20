unit View.CadTab.CondPagamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, System.Actions,
  Vcl.ActnList, Vcl.Menus, Data.DB, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, Vcl.Grids,
  Vcl.DBGrids;

type
  TViewCadTabCondPagamento = class(TViewBaseDBCad)
    tabCadastro: TTabSheet;
    groupCadastro: TGroupBox;
    panelCadastroA: TPanel;
    panelCadastroA1: TPanel;
    labelDescricao: TLabel;
    groupParcelas: TGroupBox;
    panelParcelasA: TPanel;
    labelDias: TLabel;
    labelPercentual: TLabel;
    dbgridParcelas: TDBGrid;
    dbeditDIAS: TDBEdit;
    dbeditPERCENTUAL: TDBEdit;
    dbeditNOME: TDBEdit;
    buttonDiasAdd: TBitBtn;
    buttonDiasDel: TBitBtn;
    dbcheckboxCOMPRA: TDBCheckBox;
    dbcheckboxVENDA: TDBCheckBox;
    datasourceDBdias: TDataSource;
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
