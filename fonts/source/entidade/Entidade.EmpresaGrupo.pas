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
  [PrimaryKey('ID_EMPRESA_GRUPO', NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_EMPRESA_GRUPO')]
  TEMPRESA_GRUPO = class
  private
    { Private declarations } 
    FID_EMPRESA_GRUPO: Integer;
    FNOME: Nullable<String>;
    FINATIVO: Nullable<String>;
  public 
    { Public declarations }
    //constructor Create;
    //destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_EMPRESA_GRUPO', ftInteger)]
    [Dictionary('ID_EMPRESA_GRUPO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_EMPRESA_GRUPO: Integer read FID_EMPRESA_GRUPO write FID_EMPRESA_GRUPO;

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
