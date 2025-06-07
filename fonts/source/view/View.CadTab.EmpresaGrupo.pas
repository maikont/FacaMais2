unit View.CadTab.EmpresaGrupo;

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
  TViewCadTabEmpresaGrupo = class(TViewBaseDBCad)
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
  ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo;

implementation

uses
  Controller.Cad.EmpresaGrupo,
  Model.Entidade.EmpresaGrupo,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabEmpresaGrupo }

procedure TViewCadTabEmpresaGrupo.ConfigFields;
begin
  inherited;
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditNOME,[flRequired]);
end;

procedure TViewCadTabEmpresaGrupo.DoSetFocus;
begin
  inherited;
  dbeditNOME.SetFocus;
end;

procedure TViewCadTabEmpresaGrupo.OnFormCreate;
begin
  FModelEntidade := TModelEmpresaGrupo.New(FConnection);
  FControllerCad := TControllerCadEmpresaGrupo.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadTabEmpresaGrupo);

finalization
  UnRegisterClass(TViewCadTabEmpresaGrupo);

end.
