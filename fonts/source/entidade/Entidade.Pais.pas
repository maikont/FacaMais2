unit Entidade.Pais;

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
  //
  Data.DB,
  Generics.Collections,
  System.Classes,
  System.SysUtils;

type
  [Entity]
  [Table('PAIS', '')]
  [PrimaryKey('ID_PAIS',NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_PAIS')]
  TPAIS = class
  private
    { Private declarations }
    FID_PAIS: Integer;
    FNOME: string;
    FABREVIACAO: string;
    FSIGLA: string;
    FCOD_SISCOMEX: string;
    FINATIVO: string;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_PAIS', ftInteger)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS: Integer read FID_PAIS write FID_PAIS;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: string read FNOME write FNOME;

    [Column('ABREVIACAO', ftString, 10)]
    [Dictionary('ABREVIACAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ABREVIACAO: string read FABREVIACAO write FABREVIACAO;

    [Column('SIGLA', ftString, 5)]
    [Dictionary('SIGLA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property SIGLA: string read FSIGLA write FSIGLA;

    [Column('COD_SISCOMEX', ftString, 5)]
    [Dictionary('COD_SISCOMEX', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COD_SISCOMEX: string read FCOD_SISCOMEX write FCOD_SISCOMEX;

    [Column('INATIVO', ftString, 1)]
    [Dictionary('INATIVO', 'Mensagem de validação', 'N', '', '', taLeftJustify)]
    property INATIVO: string read FINATIVO write FINATIVO;
  end;

implementation

constructor TPAIS.Create;
begin

end;

destructor TPAIS.Destroy;
begin

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TPAIS)

end.
