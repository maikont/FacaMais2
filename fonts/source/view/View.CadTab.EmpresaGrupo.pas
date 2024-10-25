unit View.CadTab.EmpresaGrupo;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Data.DB,
  System.Classes,
  System.ImageList,
  Vcl.Buttons,
  Vcl.Controls,
  Vcl.DBCtrls,
  Vcl.ExtCtrls,
  Vcl.ImgList,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,
  View.Base.DB.Cad, Vcl.ComCtrls, System.Actions, Vcl.ActnList,
  Vcl.CategoryButtons, Vcl.WinXPanels;

type
  TViewCadTabEmpresaGrupo = class(TViewBaseDBCad)
    tabCadastro: TTabSheet;
    groupCadastro1: TGroupBox;
    dbeditNOME: TDBEdit;
    labelNOME: TLabel;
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
  Tools4D.Router,
  Tools4D.Types;

{$R *.dfm}

{ TViewCadTabEmpresaGrupo }

procedure TViewCadTabEmpresaGrupo.ConfigFields;
begin
  inherited;
  DataBase.Config(datasourceDB)
    .Field(dbeditNOME,[flRequired])
    .Field(dbcheckboxINATIVO,[flNull],'N');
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
