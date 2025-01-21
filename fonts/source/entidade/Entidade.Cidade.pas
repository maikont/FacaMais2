unit Entidade.Cidade;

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
  [Table('CIDADE', '')]
  [PrimaryKey('ID_CIDADE',NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_CIDADE')]
  TCIDADE = class
  private
    { Private declarations }
    FID_CIDADE: Integer;
    FINATIVO: String;
    FID_ESTADO: Integer;
    FID_PAIS: Integer;
    FID_MICRORREGIAO: Integer;
    FNOME: String;
    FNOME_COMPLETO: String;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_CIDADE', ftInteger)]
    [Dictionary('ID_CIDADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_CIDADE: Integer read FID_CIDADE write FID_CIDADE;

    [Column('INATIVO', ftString, 1)]
    [Dictionary('INATIVO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property INATIVO: String read FINATIVO write FINATIVO;

    [Column('ID_ESTADO', ftInteger)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ESTADO: Integer read FID_ESTADO write FID_ESTADO;

    [Column('ID_PAIS', ftInteger)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS: Integer read FID_PAIS write FID_PAIS;

    [Column('ID_MICRORREGIAO', ftInteger)]
    [Dictionary('ID_MICRORREGIAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_MICRORREGIAO: Integer read FID_MICRORREGIAO write FID_MICRORREGIAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: String read FNOME write FNOME;

    [Column('NOME_COMPLETO', ftString, 100)]
    [Dictionary('NOME_COMPLETO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME_COMPLETO: String read FNOME_COMPLETO write FNOME_COMPLETO;
  end;

implementation

constructor TCIDADE.Create;
begin

end;

destructor TCIDADE.Destroy;
begin

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TCIDADE)

end.
