unit View.CadTab.Estado;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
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
  TViewTabCadEstado = class(TViewBaseDBCad)
    buttonICMSAlterar: TBitBtn;
    buttonICMSCancelar: TBitBtn;
    buttonICMSExcluir: TBitBtn;
    buttonICMSIncluir: TBitBtn;
    dbeditALIQUOTA: TDBEdit;
    dbeditALIQUOTA_ISENTO: TDBEdit;
    dbeditID_DESTINO: TDBEdit;
    dbeditID_PAIS: TDBEdit;
    dbeditID_REGIAO: TDBEdit;
    dbeditNOME: TDBEdit;
    dbeditSIGLA: TDBEdit;
    dbgridICMS: TDBGrid;
    editDESTINO: TEdit;
    editPAIS: TEdit;
    editREGIAO: TEdit;
    groupCadastro: TGroupBox;
    groupICMS: TGroupBox;
    labelALIQUOTA: TLabel;
    labelALIQUOTA_ISENTO: TLabel;
    labelID_DESTINO: TLabel;
    labelNOME: TLabel;
    labelPAIS: TLabel;
    labelRegiao: TLabel;
    labelSIGLA: TLabel;
    panelICMSControles: TPanel;
    tabCadastro: TTabSheet;
    tabICMS: TTabSheet;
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
  ViewTabCadEstado: TViewTabCadEstado;

implementation

uses
  Controller.Cad.Comum,
  Controller.Cad.Estado,
  Model.Entidade.Estado,
  System.MyUtils,
  System.StrUtils,
  Tools4D,
  Tools4D.Router,
  Tools4D.Types;

{$R *.dfm}

{ TViewTabCadEstado }

procedure TViewTabCadEstado.ConfigFields;
begin
  Database.Config(datasourceDB)
    .Field(dbeditALIQUOTA)
    .Field(dbeditALIQUOTA_ISENTO)
    .Field(dbeditID_DESTINO)
    .Field(dbeditID_PAIS,[flRequired])
    .Field(dbeditID_REGIAO)
    .Field(dbeditNOME,[flRequired])
    .Field(dbeditSIGLA,[flRequired]);
end;

procedure TViewTabCadEstado.DoSetFocus;
begin
  inherited;
  Component.SetFocus(dbeditNOME);
end;

procedure TViewTabCadEstado.OnFormCreate;
begin
  FModelEntidade := TModelEstado.New(FConnection);
  FControllerCad := TControllerCadEstado.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewTabCadEstado);

finalization
  UnRegisterClass(TViewTabCadEstado);

end.
