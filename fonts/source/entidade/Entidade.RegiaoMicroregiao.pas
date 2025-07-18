unit Entidade.RegiaoMicroregiao;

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
  [Table('REGIAO_MICROREGIAO', '')]
  [PrimaryKey('ID_MICROREGIAO',NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_MICROREGIAO')]
  TREGIAO_MICROREGIAO = class
  private
    { Private declarations }
    FID_MICROREGIAO: Integer;
    FID_REGIAO: Integer;
    FNOME: string;
  public
    { Public declarations }
    //constructor Create;
    //destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_MICROREGIAO', ftInteger)]
    [Dictionary('ID_MICROREGIAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_MICROREGIAO: Integer read FID_MICROREGIAO write FID_MICROREGIAO;

    [Column('ID_REGIAO', ftInteger)]
    [Dictionary('ID_REGIAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_REGIAO: Integer read FID_REGIAO write FID_REGIAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: string read FNOME write FNOME;
  end;

implementation

initialization
  TRegisterClass.RegisterEntity(TREGIAO_MICROREGIAO)

end.
