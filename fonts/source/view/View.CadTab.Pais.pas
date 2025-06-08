unit View.CadTab.Pais;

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
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.ImgList,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,
  View.Base.DB.Cad;

type
  TViewCadTabPais = class(TViewBaseDBCad)
    dbeditABREVIACAO: TDBEdit;
    dbeditCOD_SISCOMEX: TDBEdit;
    dbeditNOME: TDBEdit;
    dbeditSIGLA: TDBEdit;
    groupCadastro: TGroupBox;
    labelABREVIACAO: TLabel;
    labelCOD_SISCOMEX: TLabel;
    labelNOME: TLabel;
    labelSIGLA: TLabel;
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
  ViewCadTabPais: TViewCadTabPais;

implementation

uses
  Controller.Cad.Pais,
  Model.Entidade.Pais,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}
{ TViewTabCadPais }

procedure TViewCadTabPais.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditABREVIACAO,[flRequired])
    .Field(dbeditCOD_SISCOMEX)
    .Field(dbeditNOME,[flRequired])
    .Field(dbeditSIGLA,[flRequired]);
end;

procedure TViewCadTabPais.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewCadTabPais.OnFormCreate;
begin
  FModelEntidade := TModelPais.New(FConnection);
  FControllerCad := TControllerCadPais.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadTabPais);

finalization
  UnRegisterClass(TViewCadTabPais);

end.
