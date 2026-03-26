unit View.CadEmpresaGrupo;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Data.DB,
  System.Actions,
  System.Classes,
  System.ImageList,
  Vcl.ActnList,
  Vcl.Buttons,
  Vcl.CategoryButtons,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.DBCtrls,
  Vcl.ExtCtrls,
  Vcl.ImgList,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,
  Vcl.WinXPanels,
  View.Base.DB.Cad;

type
  TViewCadEmpresaGrupo = class(TViewBaseDBCad)
    dbeditNOME: TDBEdit;
    groupCadastro1: TGroupBox;
    labelNOME: TLabel;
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
  ViewCadEmpresaGrupo: TViewCadEmpresaGrupo;

implementation

uses
  Controller.CadEmpresaGrupo,
  Model.Entidade.CadEmpresaGrupo,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabEmpresaGrupo }

procedure TViewCadEmpresaGrupo.ConfigFields;
begin
  inherited;
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditNOME,[flRequired]);
end;

procedure TViewCadEmpresaGrupo.DoSetFocus;
begin
  inherited;
  dbeditNOME.SetFocus;
end;

procedure TViewCadEmpresaGrupo.OnFormCreate;
begin
  FModelEntidade := TModelCadEmpresaGrupo.New(FConnection);
  FControllerCad := TControllerCadEmpresaGrupo.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadEmpresaGrupo);

finalization
  UnRegisterClass(TViewCadEmpresaGrupo);

end.
