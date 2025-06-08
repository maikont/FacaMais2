unit Entidade.EmpresaGrupo;

interface

uses
  Data.DB,
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes,
  dbcbr.mapping.register,
  dbcbr.types.mapping,
  Generics.Collections,
  ormbr.types.blob,
  ormbr.types.lazy,
  ormbr.types.nullable,
  System.Classes,
  System.SysUtils;

type
  [Entity]
  [Table('EMPRESA_GRUPO', '')]
  [PrimaryKey('ID_GRUPO_EMPRESA', NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_GRUPO_EMPRESA')]
  TEMPRESA_GRUPO = class
  private
    { Private declarations } 
    FID_GRUPO_EMPRESA: Integer;
    FNOME: Nullable<String>;
    FINATIVO: Nullable<String>;
  public 
    { Public declarations }
    //constructor Create;
    //destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_GRUPO_EMPRESA', ftInteger)]
    [Dictionary('ID_GRUPO_EMPRESA', 'Mensagem de validação', '', '0000', '', taCenter)]
    property ID_GRUPO_EMPRESA: Integer read FID_GRUPO_EMPRESA write FID_GRUPO_EMPRESA;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;

    [Column('INATIVO', ftString, 1)]
    [Dictionary('INATIVO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property INATIVO: Nullable<String> read FINATIVO write FINATIVO;
  end;

implementation

initialization
  TRegisterClass.RegisterEntity(TEMPRESA_GRUPO)

end.
