unit App.Browser.Tables;

interface

uses
  System.Classes,
  Unitool.Search.Classes;

type
  iAppBrowserTables = interface
  ['{4DE019CA-5DC0-44A3-B1D9-018B31A149A8}']
    function Cidade: TUSBrowser;
    function CondPagamento: TUSBrowser;
    function Empresa: TUSBrowser;
    function EmpresaGrupo: TUSBrowser;
    function Estado: TUSBrowser;
    function Pais: TUSBrowser;
    function Regiao: TUSBrowser;
    function RegiaoMicroregiao(AIdRegiao: string=''): TUSBrowser;
  end;

  TAppBrowserTables = class(TInterfacedObject, iAppBrowserTables)
  private
  { Private declarations }
    FDestroyBrowse: Boolean;
    FUSBrowser: TUSBrowser;
    procedure CreateBrowser(AComponentCODE,AComponentDESCRIPTION: TComponent);
  public
  { Public declarations }
    constructor Create(AComponentCODE,AComponentDESCRIPTION: TComponent; ADestroyBrowse: Boolean);
    destructor Destroy; override;
    class function New: iAppBrowserTables; overload;
    class function New(AComponentCODE,AComponentDESCRIPTION: TComponent): iAppBrowserTables; overload;
  { declarations of iAppBrowserTables }
    function Cidade: TUSBrowser;
    function CondPagamento: TUSBrowser;
    function Empresa: TUSBrowser;
    function EmpresaGrupo: TUSBrowser;
    function Estado: TUSBrowser;
    function Pais: TUSBrowser;
    function Regiao: TUSBrowser;
    function RegiaoMicroregiao(AIdRegiao: string=''): TUSBrowser;
  protected
  { Protected declarations }
  end;

implementation

uses
  Model.Connection,
  System.SysUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Base.Types,
  Unitool.Component.Column,
  Unitool.Search.Table,
  Unitool.Search.Types,
  Vcl.Forms,
  View.Fundo;

{ TAppBrowserTables }

{$REGION 'Class methods'}
class function TAppBrowserTables.New: iAppBrowserTables;
begin
  Result := Self.Create(nil,nil,False);
end;

class function TAppBrowserTables.New(AComponentCODE,
  AComponentDESCRIPTION: TComponent): iAppBrowserTables;
begin
  Result := Self.Create(AComponentCODE,AComponentDESCRIPTION,True);
end;

constructor TAppBrowserTables.Create(AComponentCODE,AComponentDESCRIPTION: TComponent;
  ADestroyBrowse: Boolean);
begin
  // se a classe foi criada por formulario de pesquisa e selecao, define a variavel
  // FDestroyBrowse para true, e ao final da utilizacao destroi esta instancia.
  FDestroyBrowse := ADestroyBrowse;
  CreateBrowser(AComponentCODE,AComponentDESCRIPTION);
end;

procedure TAppBrowserTables.CreateBrowser(AComponentCODE,
  AComponentDESCRIPTION: TComponent);
begin
  FUSBrowser := TUSBrowser.Create;
  FUSBrowser.Background := ViewFundo;
  FUSBrowser.Icon := Application.Icon;
  FUSBrowser.Component_CODE := AComponentCODE;
  FUSBrowser.Component_DESCRIPTION := AComponentDESCRIPTION;
  FUSBrowser.Connection := modelConnection.FConnQuery;
  FUSBrowser.Table.FieldActive := 'INATIVO';
  FUSBrowser.Table.ValueActive := 'N';
end;

destructor TAppBrowserTables.Destroy;
begin
  // se o valor da variavel FDestroyBrowse for true, destroi a classe criada.
  if FDestroyBrowse then
    FreeAndNil(FUSBrowser);

  inherited;
end;
{$ENDREGION}

function TAppBrowserTables.Cidade: TUSBrowser;
begin
  Result := FUSBrowser;
  with Result do
  begin
    Caption := 'Cidades';
    with Table do
    begin
      Name := 'CIDADE';
      //--------------------------------------
      //Columns
      UComponent.ColumnAdd(Columns)
        .FieldName('ID_CIDADE')
        .TitleCaption('Código')
        .DisplayFormat('0000000')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .Width(75);
      UComponent.ColumnAdd(Columns)
        .FieldName('NOME_COMPLETO')
        .TitleCaption('Nome Completo')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
    end;
  end;
end;

function TAppBrowserTables.CondPagamento: TUSBrowser;
begin
  Result := FUSBrowser;
  with Result do
  begin
    Caption := 'Condições de Pagamento';
    with Table do
    begin
//      Name := 'CIDADE';
//      //--------------------------------------
//      //Columns
//      UComponent.ColumnAdd(Columns)
//        .FieldName('ID_CIDADE')
//        .TitleCaption('Código')
//        .DisplayFormat('0000000')
//        .ResultType(rtCode)
//        .SelecterFlags([sfOrderBy,sfFilterBy])
//        .Width(75);
//      UComponent.ColumnAdd(Columns)
//        .FieldName('NOME_COMPLETO')
//        .TitleCaption('Nome Completo')
//        .ResultType(rtDescription)
//        .SelecterFlags([sfFilterBy]);
    end;
  end;
end;

function TAppBrowserTables.Empresa: TUSBrowser;
begin
  Result := FUSBrowser;
  with Result do
  begin
    Caption := 'Empresas';
    with Table do
    begin
      Name := 'EMPRESA';
      //--------------------------------------
      //Columns
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_EMPRESA')
        .TitleCaption('Código')
        .DisplayFormat('0000')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .ValueAs(asInteger)
        .Width(75);
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .SelecterFlags([sfFilterBy]);
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('FANTASIA')
        .TitleCaption('Fantasia')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
    end;
  end;
end;

function TAppBrowserTables.EmpresaGrupo: TUSBrowser;
begin
  Result := FUSBrowser;
  with Result do
  begin
    Caption := 'Grupos Empresariais';
    with Table do
    begin
      Name := 'EMPRESA_GRUPO';
      //--------------------------------------
      //Columns
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_EMPRESA_GRUPO')
        .TitleCaption('Código')
        .DisplayFormat('0000')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .ValueAs(asInteger)
        .Width(75);
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy])
        .ValueAs(asString);
    end;
  end;
end;

function TAppBrowserTables.Estado: TUSBrowser;
begin
  Result := FUSBrowser;
  with Result do
  begin
    Caption := 'Estados';
    with Table do
    begin
      Name := 'ESTADO';
      //--------------------------------------
      //Columns
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_ESTADO')
        .TitleCaption('Código')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .Width(75);
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
      UComponent.ColumnAdd(Columns)
        .TableName('PAIS')
        .FieldName('NOME')
        .FieldAlias('PAIS')
        .TitleCaption('País')
        .SelecterFlags([sfFilterBy])
        .Width(50);
      FixedFilters.Add('ESTADO.ID_PAIS = PAIS.ID_PAIS');
    end;
  end;
end;

function TAppBrowserTables.Pais: TUSBrowser;
begin
  Result := FUSBrowser;
  with Result do
  begin
    Caption := 'Países';
    with Table do
    begin
      Name := 'PAIS';
      //--------------------------------------
      //Columns
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_PAIS')
        .TitleCaption('Código')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .Width(75);
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
    end;
  end;
end;

function TAppBrowserTables.Regiao: TUSBrowser;
begin
  Result := FUSBrowser;
  with Result do
  begin
    Caption := 'Regiões';
    with Table do
    begin
      Name := 'REGIAO';
      //--------------------------------------
      //Columns
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_REGIAO')
        .TitleCaption('Código')
        .DisplayFormat('0000')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .Width(75);
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
    end;
  end;
end;

function TAppBrowserTables.RegiaoMicroregiao(AIdRegiao: string=''): TUSBrowser;
begin
  Result := FUSBrowser;
  with Result do
  begin
    Caption := 'Microregiões';
    with Table do
    begin
      Name := 'REGIAO_MICROREGIAO';
      //--------------------------------------
      //Columns
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_MICROREGIAO')
        .TitleCaption('Código')
        .DisplayFormat('0000')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .Width(75);
      UComponent.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
      if AIdRegiao<>'' then
        FixedFilters.Add('ID_REGIAO = ' +AIdRegiao);
    end;
  end;
end;

end.
