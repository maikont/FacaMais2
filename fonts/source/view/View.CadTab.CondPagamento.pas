unit View.CadTab.CondPagamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, System.Actions,
  Vcl.ActnList, Vcl.Menus, Data.DB, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, Vcl.Grids,
  Vcl.DBGrids;

type
  TViewCondPagamento = class(TViewBaseDBCad)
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
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    dbcheckboxCOMPRA: TDBCheckBox;
    dbcheckboxVENDA: TDBCheckBox;
    datasourceDIA: TDataSource;
    procedure BitBtn1Click(Sender: TObject);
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
  ViewCondPagamento: TViewCondPagamento;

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

procedure TViewCondPagamento.BitBtn1Click(Sender: TObject);
begin
//
end;

procedure TViewCondPagamento.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditNOME,[flRequired])
    .Field(dbcheckboxVENDA)
    .Field(dbcheckboxCOMPRA);
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditDIAS)
    .Field(dbeditPERCENTUAL);
end;

procedure TViewCondPagamento.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewCondPagamento.OnFormCreate;
begin
  FModelEntidade := TModelCondPagto.New(FConnection);
  FControllerCad := TControllerCadCondPagto.New(FModelEntidade.DataSet);

  inherited;
end;

end.
