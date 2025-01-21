unit Entidade.Estado;

interface

uses
  // OrmBr
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes,
  dbcbr.mapping.register,
  dbcbr.types.mapping,
  ormbr.types.blob,
  ormbr.types.lazy,
  ormbr.types.nullable,
  // Relations
  Entidade.EstadoIcms,
  //
  Data.DB,
  Generics.Collections,
  System.Classes,
  System.SysUtils;

type
  [Entity]
  [Table('ESTADO', '')]
  [PrimaryKey('ID_ESTADO',NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_ESTADO')]
  TESTADO = class
  private
    { Private declarations }
    FID_ESTADO: Integer;
    FID_PAIS: Integer;
    FID_REGIAO: Integer;
    FSIGLA: string;
    FNOME: string;
    FINATIVO: string;

    //Relation Tables
    FESTADO_ICMS: TObjectList<TESTADO_ICMS>;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_ESTADO', ftInteger)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ESTADO: Integer read FID_ESTADO write FID_ESTADO;

    [Column('ID_PAIS', ftInteger)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS: Integer read FID_PAIS write FID_PAIS;

    [Column('ID_REGIAO', ftInteger)]
    [Dictionary('ID_REGIAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_REGIAO: Integer read FID_REGIAO write FID_REGIAO;

    [Restrictions([NotNull])]
    [Column('SIGLA', ftString, 5)]
    [Dictionary('SIGLA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property SIGLA: string read FSIGLA write FSIGLA;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: string read FNOME write FNOME;

    [Column('INATIVO', ftString, 1)]
    [Dictionary('INATIVO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property INATIVO: string read FINATIVO write FINATIVO;

    //Relation Tables
    [Association(OneToMany,'ID_ESTADO','ESTADO_ICMS','ID_ESTADO')]
    [CascadeActions([CascadeNone,CascadeInsert, CascadeUpdate, CascadeDelete])]
    property ESTADO_ICMS: TObjectList<TESTADO_ICMS> read FESTADO_ICMS write FESTADO_ICMS;
  end;

implementation

constructor TESTADO.Create;
begin
  FESTADO_ICMS := TObjectList<TESTADO_ICMS>.Create;

end;

destructor TESTADO.Destroy;
begin
  if Assigned(FESTADO_ICMS) then
    FESTADO_ICMS.Free;

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TESTADO)

end.
