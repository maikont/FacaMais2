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
    labelNOME: TLabel;
    dbeditNOME: TDBEdit;
    dbcheckboxINATIVO: TDBCheckBox;
  private
    { Private declarations }
  public
    { Public declarations }
  protected
    { Protected declarations }
    // <View.Base.DB.Cad> inheritance methods (usar override)
//    procedure OnButtonClickCopy; override;
    // <View.Base.DB> inherited methods (usar override)
//    procedure ConfigEvents; override;
    procedure OnFormCreate; override;
    procedure ConfigFields; override;
//    procedure ConfigLoadValues; override;
    procedure DoSetFocus; override;
//    procedure OnFormShow; override;
  end;

var
  ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo;

implementation

uses
  Controller.Form.EmpresaGrupo,
  Model.Entidade.EmpresaGrupo,
  Tools4D.Router,
  Tools4D.Types;

{$R *.dfm}

{ TViewCadTabEmpresaGrupo }

procedure TViewCadTabEmpresaGrupo.ConfigFields;
begin
  inherited;
  DataBase.Config(datasourceDB)
    .Field(dbeditCadNome,'NOME',[flReadOnly])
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
  FControllerForm := TControllerFormEmpresaGrupo.New(FModelEntidade.DataSet);

  inherited;
end;

initialization
  RegisterClass(TViewCadTabEmpresaGrupo);

finalization
  UnRegisterClass(TViewCadTabEmpresaGrupo);

end.
