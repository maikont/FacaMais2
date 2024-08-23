unit View.CadTab.EmpresaGrupo;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  // OrmBr
  ormbr.container.dataset.interfaces,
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
  View.Base.DB.Cad;

type
  TViewCadTabEmpresaGrupo = class(TViewBaseDBCad)
    dbcheckboxINATIVO: TDBCheckBox;
    dbeditNOME: TDBEdit;
    labelNOME: TLabel;
    panelGrupoEmpresa: TPanel;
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
//    procedure CreateDataSet; override;
//    procedure OnFormCreate; override;
//    procedure OnFormShow; override;
    { inherited from <View.Base.DB.Cad> (override) }
//    function ApplyUpdates: Boolean; override;
//    function CanSave: Boolean; override;
    procedure CloseTable; override;
    procedure DoActAlterar; override;
//    procedure DoActBuscar; override;
//    procedure DoActCopiar; override;
    procedure DoActDesfazer; override;
    procedure DoActExcluir; override;
    procedure DoActIncluir; override;
//    procedure DoActProcurar; override;
    procedure DoActSalvar; override;
    procedure OpenTable(const AValue:string); override;
//    procedure ScrollTable(AActionScroll: string); override;
  end;

var
  ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo;

implementation

uses
  Tools4D.Router,
  Tools4D.Types,
  Conexao.ORMBr.Container,
  Controller.CadTab.EmpresaGrupo;

{$R *.dfm}

{ TViewCadTabEmpresaGrupo }

procedure TViewCadTabEmpresaGrupo.CloseTable;
begin
  inherited;
  FEMPRESA_GRUPO.Close;
end;

procedure TViewCadTabEmpresaGrupo.ConfigEntidade;
begin
  inherited;
  FEMPRESA_GRUPO := TConexaoORMBrContainer<TEMPRESA_GRUPO>.Create(FOrmConnection,FMainTable);
end;

procedure TViewCadTabEmpresaGrupo.ConfigFields;
begin
  inherited;
  DataBase.Config(datasourceDB)
    .Field(dbeditCadNome)
    .Field(dbeditNOME,[flRequired])
    .Field(dbcheckboxINATIVO,[flNull],'N');
end;

procedure TViewCadTabEmpresaGrupo.DoActAlterar;
begin
  inherited;
  FEMPRESA_GRUPO.Edit;
end;

procedure TViewCadTabEmpresaGrupo.DoActDesfazer;
begin
  inherited;
  FEMPRESA_GRUPO.Cancel;
end;

procedure TViewCadTabEmpresaGrupo.DoActExcluir;
begin
  inherited;
  FEMPRESA_GRUPO.Delete;
end;

procedure TViewCadTabEmpresaGrupo.DoActIncluir;
begin
  inherited;
  FMainTable.DisableControls;
  FEMPRESA_GRUPO.Close;
  FEMPRESA_GRUPO.Append;
  TControllerEmpresaGrupo.New.DefaultValues(FEMPRESA_GRUPO);
  FMainTable.EnableControls;
end;

procedure TViewCadTabEmpresaGrupo.DoActSalvar;
begin
  inherited;

end;

procedure TViewCadTabEmpresaGrupo.OpenTable(const AValue: string);
begin
  inherited;
  FEMPRESA_GRUPO.Open(AValue);
end;

initialization
  RegisterClass(TViewCadTabEmpresaGrupo);

finalization
  UnRegisterClass(TViewCadTabEmpresaGrupo);

end.
