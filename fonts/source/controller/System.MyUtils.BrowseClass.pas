unit System.MyUtils.BrowseClass;

interface

uses
  Search.Classes,
  System.Classes;

type
  iBrowseClass = interface
  ['{4F01FE7F-B749-4D43-823C-5CAE82F4C1B9}']
    function Cidade: TSBrowse;
    function Empresa: TSBrowse;
    function EmpresaGrupo: TSBrowse;
    function Estado: TSBrowse;
    function Pais: TSBrowse;
  end;

  TBrowseClass = class(TInterfacedObject, iBrowseClass)
  private
  { Private declarations }
    FDestroyBrowse: Boolean;
    FSBrowse: TSBrowse;
  public
  { Public declarations }
    constructor Create; overload;
    constructor Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent); overload;
    destructor Destroy; override;
    class function New: iBrowseClass; overload;
    class function New(AComponent_CODE, AComponent_DESCRIPTION: TComponent): iBrowseClass; overload;
  { declarations of iBrowseClass }
    function Cidade: TSBrowse;
    function Empresa: TSBrowse;
    function EmpresaGrupo: TSBrowse;
    function Estado: TSBrowse;
    function Pais: TSBrowse;
  protected

  end;

implementation

uses
  Model.Connection,
  Search.Table,
  Search.Types,
  System.SysUtils,
  Tools4D,
  Tools4D.Component.Column,
  Tools4D.Router,
  Tools4D.Types,
  Vcl.Forms,
  View.Fundo;

{ TBrowseClass }

function TBrowseClass.Cidade: TSBrowse;
begin
  Result := FSBrowse;
  with Result do
  begin
    Caption := 'Cidades';
    with Table do
    begin
      Name := 'CIDADE';
      PreFilters.Add('INATIVO = ' +QuotedStr('N'));
      TableRelation := trPrimary;
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .DisplayFormat('0000000')
        .FieldName('ID_CIDADE')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .TitleCaption('Código')
        .Width(75);
      Component.ColumnAdd(Columns)
        .FieldName('NOME_COMPLETO')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy])
        .TitleCaption('Nome Completo');
      Component.ColumnAdd(Columns)
        .FieldName('ID_ESTADO')
        .SelecterFlags([sfFilterBy])
        .TitleCaption('Estado')
        .Width(50);
      Component.ColumnAdd(Columns)
        .FieldName('ID_PAIS')
        .SelecterFlags([sfFilterBy])
        .TitleCaption('País')
        .Width(50);
    end;
  end;
end;

constructor TBrowseClass.Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
begin
  FDestroyBrowse := True;
  FSBrowse := TSBrowse.Create;
  FSBrowse.Icon := Application.Icon;
  FSBrowse.Component_CODE := AComponent_CODE;
  FSBrowse.Component_DESCRIPTION := AComponent_DESCRIPTION;
  FSBrowse.Connection := modelConnection.FConnQuery;
end;

constructor TBrowseClass.Create;
begin
  FDestroyBrowse := False;
  FSBrowse := TSBrowse.Create;
  FSBrowse.Background := ViewFundo;
  FSBrowse.Connection := modelConnection.FConnQuery;
end;

destructor TBrowseClass.Destroy;
begin
  if FDestroyBrowse then
    FreeObject(FSBrowse);

  inherited;
end;

function TBrowseClass.Empresa: TSBrowse;
begin
  Result := FSBrowse;
  with Result do
  begin
    Caption := 'Empresas';
    with Table do
    begin
      Name := 'EMPRESA';
      PreFilters.Add('INATIVO = ' +QuotedStr('N'));
      TableRelation := trPrimary;
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .DisplayFormat('0000')
        .FieldName('ID_EMPRESA')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .TitleCaption('Código')
        .ValueAs(asInteger)
        .Width(75);
      Component.ColumnAdd(Columns)
        .FieldName('NOME')
//        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy])
        .TitleCaption('Nome');
      Component.ColumnAdd(Columns)
        .FieldName('FANTASIA')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy])
        .TitleCaption('Fantasia');
    end;
  end;
end;

function TBrowseClass.EmpresaGrupo: TSBrowse;
begin
  Result := FSBrowse;
  with Result do
  begin
    Caption := 'Grupos Empresariais';
    with Table do
    begin
      Name := 'EMPRESA_GRUPO';
      PreFilters.Add('INATIVO = ' +QuotedStr('N'));
      TableRelation := trPrimary;
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .DisplayFormat('0000')
        .FieldName('ID_GRUPO_EMPRESA')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .TitleCaption('Código')
        .ValueAs(asInteger)
        .Width(75);
      Component.ColumnAdd(Columns)
        .FieldName('NOME')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy])
        .TitleCaption('Nome')
        .ValueAs(asString);
    end;
  end;
end;

function TBrowseClass.Estado: TSBrowse;
begin
  Result := FSBrowse;
  with Result do
  begin
    Caption := 'Estados';
    with Table do
    begin
      Name := 'ESTADO';
      PreFilters.Add('INATIVO = ' +QuotedStr('N'));
      TableRelation := trPrimary;
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .FieldName('ID_ESTADO')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .TitleCaption('Cód. IBGE')
        .Width(75);
      Component.ColumnAdd(Columns)
        .FieldName('NOME')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy])
        .TitleCaption('Nome');
      Component.ColumnAdd(Columns)
        .FieldName('ID_PAIS')
        .SelecterFlags([sfFilterBy])
        .TitleCaption('País')
        .Width(50);
    end;
  end;
end;

class function TBrowseClass.New: iBrowseClass;
begin
  Result := Self.Create;
end;

class function TBrowseClass.New(AComponent_CODE, AComponent_DESCRIPTION: TComponent): iBrowseClass;
begin
  Result := Self.Create(AComponent_CODE,AComponent_DESCRIPTION);
end;

function TBrowseClass.Pais: TSBrowse;
begin
  Result := FSBrowse;
  with Result do
  begin
    Caption := 'Países';
    with Table do
    begin
      Name := 'PAIS';
      PreFilters.Add('INATIVO = ' +QuotedStr('N'));
      TableRelation := trPrimary;
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .FieldName('ID_PAIS')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .TitleCaption('Cód. Sped')
        .Width(75);
      Component.ColumnAdd(Columns)
        .FieldName('NOME')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy])
        .TitleCaption('Nome');
    end;
  end;
end;

end.
