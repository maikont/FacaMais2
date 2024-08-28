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
  View.Base.DB.Cad;

type
  TViewCadTabEmpresaGrupo = class(TViewBaseDBCad)
    dbcheckboxINATIVO: TDBCheckBox;
    dbeditNOME: TDBEdit;
    labelNOME: TLabel;
    panelGrupoEmpresa: TPanel;
  private
    { Private declarations }
  public
    { Public declarations }
  protected
    { Protected declarations }
    { inherited from <View.Base.DB> (override) }
//    procedure ConfigEvents; override;
    procedure ConfigFields; override;
//    procedure ConfigLoadData; override;
//    procedure CreateDataSet; override;
    procedure AfterFormCreate; override;
    procedure OnFormCreate; override;
//    procedure OnFormShow; override;
    { inherited from <View.Base.DB.Cad> (override) }
  end;

var
  ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo;

implementation

uses
  Model.Entidade.EmpresaGrupo,
  Tools4D.Router,
  Tools4D.Types, Controller.Form.EmpresaGrupo;

{$R *.dfm}

{ TViewCadTabEmpresaGrupo }

procedure TViewCadTabEmpresaGrupo.AfterFormCreate;
begin
  inherited;
  FControllerForm := TControllerFormEmpresaGrupo.New(FModelEntidade.DataSet);
end;

procedure TViewCadTabEmpresaGrupo.ConfigFields;
begin
  inherited;
  DataBase.Config(datasourceDB)
    .Field(dbeditCadNome,'NOME',[flReadOnly])
    .Field(dbeditNOME,[flRequired])
    .Field(dbcheckboxINATIVO,[flNull],'N');
end;


procedure TViewCadTabEmpresaGrupo.OnFormCreate;
begin
  FModelEntidade := TModelEmpresaGrupo.New(FConnection);
  inherited;
end;

initialization
  RegisterClass(TViewCadTabEmpresaGrupo);

finalization
  UnRegisterClass(TViewCadTabEmpresaGrupo);

end.
