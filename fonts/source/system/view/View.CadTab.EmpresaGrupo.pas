unit View.CadTab.EmpresaGrupo;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Data.DB,
  Entidade.EmpresaGrupo,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.Buttons,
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
  View.Base.DB.Cad, ormbr.container.dataset.interfaces;

type
  TViewCadTabEmpresaGrupo = class(TViewBaseDBCad)
    panelGrupoEmpresa: TPanel;
    labelNOME: TLabel;
    dbeditNOME: TDBEdit;
    dbcheckboxINATIVO: TDBCheckBox;
  private
    { Private declarations }
    FEMPRESA_GRUPO: IContainerDataSet<TEMPRESA_GRUPO>;
  public
    { Public declarations }
  protected
    { Protected declarations }
    { inherited from <View.Base.DB> (override) }
    procedure ConfigEntidade; override;
//    procedure ConfigEvents; override;
    procedure ConfigFields; override;
//    procedure ConfigLoadData; override;
//    procedure Connect; override;
//    procedure OnFormCreate; override;
//    procedure OnFormShow; override;
  end;

var
  ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo;

implementation

uses
  dbConexao.Container.ORMBr,
  DelphiTools,
  DelphiTools.Types;

{$R *.dfm}

{ TViewCadTabEmpresaGrupo }

procedure TViewCadTabEmpresaGrupo.ConfigEntidade;
begin
  inherited;
  FEMPRESA_GRUPO := TContainerORMBr<TEMPRESA_GRUPO>.Create(FOrmConnection,FOrmTable);
end;

procedure TViewCadTabEmpresaGrupo.ConfigFields;
begin
  inherited;
  ToolConfigField(datasourceDB)
    .Field(dbeditNOME,[flRequired])
    .Field(dbcheckboxINATIVO,[flNull],'N');
end;

initialization
  RegisterClass(TViewCadTabEmpresaGrupo);

finalization
  UnRegisterClass(TViewCadTabEmpresaGrupo);

end.
