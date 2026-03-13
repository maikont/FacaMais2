unit View.Tab.Pais;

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
  TViewTabPais = class(TViewBaseDBCad)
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
  ViewTabPais: TViewTabPais;

implementation

uses
  Controller.Tab.Pais,
  Model.Entidade.Pais,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}
{ TViewTabCadPais }

procedure TViewTabPais.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditABREVIACAO,[flRequired])
    .Field(dbeditCOD_SISCOMEX)
    .Field(dbeditNOME,[flRequired])
    .Field(dbeditSIGLA,[flRequired]);
end;

procedure TViewTabPais.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewTabPais.OnFormCreate;
begin
  FModelEntidade := TModelPais.New(FConnection);
  FControllerCad := TControllerCadPais.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewTabPais);

finalization
  UnRegisterClass(TViewTabPais);

end.
