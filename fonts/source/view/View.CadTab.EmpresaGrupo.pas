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
    procedure buttonPesquisarClick(Sender: TObject);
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
  Tools4D,
  Tools4D.Router,
  Tools4D.Types,
  Conexao.ORMBr.Container,
  Controller.CadTab.EmpresaGrupo,
  System.Rtti,
  System.MyUtils,
  dbcbr.mapping.explorer,
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes;

{$R *.dfm}

{ TViewCadTabEmpresaGrupo }

procedure TViewCadTabEmpresaGrupo.buttonPesquisarClick(Sender: TObject);
var
  LColumnList: TColumnMappingList;
  LPrimaryKey: TPrimaryKeyMapping;
  LPK_Columns: TStringList;
  i: Integer;

  LPK_Column: string;
  LColumnName: string;

begin
//  inherited;

  LPK_Columns := TStringList.Create;
  //-------------------------------------------------------------------
  LPrimaryKey := TMappingExplorer.GetMappingPrimaryKey(TEMPRESA_GRUPO);
  if LPrimaryKey <> nil then
  begin
    if LPrimaryKey.Columns.Count = 1 then
      ExtractStr(LPrimaryKey.Columns[i],LPK_Columns)
    else
    begin
      for i := 0 to Pred(LPrimaryKey.Columns.Count) do
        LPK_Columns.Add(LPrimaryKey.Columns[i]);
    end;
  end;
  for i := 0 to Pred(LPK_Columns.Count) do
  begin
    LPK_Column := LPK_Column+' '+LPK_Columns[i];
  end;
  //-------------------------------------------------------------------
  LColumnList := TMappingExplorer.GetMappingColumn(TEMPRESA_GRUPO);
  if LColumnList <> nil then
  begin
    for i := 0 to Pred(LColumnList.Count) do
      if (LColumnList[i].ColumnName = 'NOME') or
         (LColumnList[i].ColumnName = 'DESCRICAO')
      then
      begin
        LColumnName := LColumnName+' '+LColumnList[i].ColumnName;
      end;
  end;
  MyMessage.Show('Primary Keys:'+sLineBreak+LPK_Column+sDblLineBreak+
                 'Campos Nomes:'+sLineBreak+LColumnName);
  LPK_Columns.Free;

end;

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
