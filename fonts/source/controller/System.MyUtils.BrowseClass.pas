unit System.MyUtils.BrowseClass;

interface

uses
  Search.Classes,
  System.Classes;

type
  iBorwseClass = interface
  ['{4F01FE7F-B749-4D43-823C-5CAE82F4C1B9}']
    function Empresa: TSBrowse;
    function EmpresaGrupo: TSBrowse;
  end;

  TBrowseClass = class(TInterfacedObject, iBorwseClass)
  private
  { Private declarations }
    FSBrowse: TSBrowse;
  public
  { Public declarations }
    constructor Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
    destructor Destroy; override;
    class function New(AComponent_CODE, AComponent_DESCRIPTION: TComponent): iBorwseClass;
  { declarations of iBorwseClass }
  protected
  { Protected declarations }
    function Empresa: TSBrowse;
    function EmpresaGrupo: TSBrowse;
  end;

implementation

uses
  Model.Connection,
  Search.Table,
  Search.Types,
  System.SysUtils,
  Tools4D.Component.Column,
  Tools4D.Router,
  Tools4D.Types,
  Vcl.Forms,
  View.Fundo;

{ TBrowseClass }

constructor TBrowseClass.Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
begin
  FSBrowse := TSBrowse.Create;
  with FSBrowse do
  begin
    Background := ViewFundo;
    Connection := modelConnection.FConnQuery;
    Icon := Application.Icon;
    Component_CODE := AComponent_CODE;
    Component_DESCRIPTION := AComponent_DESCRIPTION;
  end;
end;

destructor TBrowseClass.Destroy;
begin

  inherited;
end;

function TBrowseClass.Empresa: TSBrowse;
begin
  with FSBrowse do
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

class function TBrowseClass.New(AComponent_CODE, AComponent_DESCRIPTION: TComponent): iBorwseClass;
begin
  Result := Self.Create(AComponent_CODE,AComponent_DESCRIPTION);
end;

end.
