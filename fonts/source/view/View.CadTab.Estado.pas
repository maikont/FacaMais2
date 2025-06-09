unit View.CadTab.Estado;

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
  TViewCadTabEstado = class(TViewBaseDBCad)
    buttonICMSAlterar: TBitBtn;
    buttonICMSDesfazer: TBitBtn;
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
    menuRecIncluirICMSLote: TMenuItem;
    panelICMSControles: TPanel;
    tabCadastro: TTabSheet;
    tabICMS: TTabSheet;
    procedure menuRecIncluirICMSLoteClick(Sender: TObject);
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
  ViewCadTabEstado: TViewCadTabEstado;

implementation

uses
  Controller.Cad.Estado,
  Model.Entidade.Estado,
  Helper,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewTabCadEstado }

procedure TViewCadTabEstado.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditID_PAIS,[flRequired])
    .Field(dbeditID_REGIAO)
    .Field(dbeditNOME,[flRequired])
    .Field(dbeditSIGLA,[flRequired]);
//    .Field(dbeditALIQUOTA)
//    .Field(dbeditALIQUOTA_ISENTO)
//    .Field(dbeditID_DESTINO)
end;

procedure TViewCadTabEstado.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewCadTabEstado.menuRecIncluirICMSLoteClick(Sender: TObject);
begin
  //todo:TViewCadTabEstado>IncluirICMSLote
  // inlcuir todos os estados na lista de aliquota de ICMS:

end;

procedure TViewCadTabEstado.OnFormCreate;
begin
  FModelEntidade := TModelEstado.New(FConnection);
  FControllerCad := TControllerCadEstado.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadTabEstado);

finalization
  UnRegisterClass(TViewCadTabEstado);

end.
