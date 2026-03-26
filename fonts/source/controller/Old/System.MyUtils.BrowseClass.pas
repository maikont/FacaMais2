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
    procedure CreateBrowse(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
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

{$REGION 'Constructos/Destructor'}
constructor TBrowseClass.Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
begin
  FDestroyBrowse := True;
  CreateBrowse(AComponent_CODE,AComponent_DESCRIPTION);
end;

constructor TBrowseClass.Create;
begin
  FDestroyBrowse := False;
  CreateBrowse(nil,nil);
end;

procedure TBrowseClass.CreateBrowse(AComponent_CODE,
  AComponent_DESCRIPTION: TComponent);
begin
  FSBrowse := TSBrowse.Create;
  FSBrowse.Background := ViewFundo;
  FSBrowse.Icon := Application.Icon;
  FSBrowse.Component_CODE := AComponent_CODE;
  FSBrowse.Component_DESCRIPTION := AComponent_DESCRIPTION;
  FSBrowse.Connection := modelConnection.FConnQuery;
  with FSBrowse.Table do
  begin
    FieldActive := 'INATIVO';
    ValueActive := 'N';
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

destructor TBrowseClass.Destroy;
begin
  //todo: vazamento de memória desta classe.
//  FreeObject(FSBrowse);

  inherited;
end;
{$ENDREGION}

function TBrowseClass.Cidade: TSBrowse;
begin
  Result := FSBrowse;
  with Result do
  begin
    Caption := 'Cidades';
    with Table do
    begin
      Name := 'CIDADE';
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .FieldName('ID_CIDADE')
        .TitleCaption('Código')
        .DisplayFormat('0000000')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .Width(75);
      Component.ColumnAdd(Columns)
        .FieldName('NOME_COMPLETO')
        .TitleCaption('Nome Completo')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
    end;
  end;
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
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_EMPRESA')
        .TitleCaption('Código')
        .DisplayFormat('0000')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .ValueAs(asInteger)
        .Width(75);
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .SelecterFlags([sfFilterBy]);
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('FANTASIA')
        .TitleCaption('Fantasia')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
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
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_GRUPO_EMPRESA')
        .TitleCaption('Código')
        .DisplayFormat('0000')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .ValueAs(asInteger)
        .Width(75);
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy])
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
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_ESTADO')
        .TitleCaption('Código')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .Width(75);
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
      Component.ColumnAdd(Columns)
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

function TBrowseClass.Pais: TSBrowse;
begin
  Result := FSBrowse;
  with Result do
  begin
    Caption := 'Países';
    with Table do
    begin
      Name := 'PAIS';
      //--------------------------------------
      //Columns
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('ID_PAIS')
        .TitleCaption('Cód. Sped')
        .ResultType(rtCode)
        .SelecterFlags([sfOrderBy,sfFilterBy])
        .Width(75);
      Component.ColumnAdd(Columns)
        .TableName(Name)
        .FieldName('NOME')
        .TitleCaption('Nome')
        .ResultType(rtDescription)
        .SelecterFlags([sfFilterBy]);
    end;
  end;
end;

end.
