unit Entidade.RegiaoMicrorregiao;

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
  [Table('REGIAO_MICRORREGIAO', '')]
  [PrimaryKey('ID_MICRORREGIAO',NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_MICRORREGIAO')]
  TREGIAO_MICRORREGIAO = class
  private
    { Private declarations }
    FID_MICRORREGIAO: Integer;
    FID_REGIAO: Integer;
    FNOME: string;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_MICRORREGIAO', ftInteger)]
    [Dictionary('ID_MICRORREGIAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_MICRORREGIAO: Integer read FID_MICRORREGIAO write FID_MICRORREGIAO;

    [Column('ID_REGIAO', ftInteger)]
    [Dictionary('ID_REGIAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_REGIAO: Integer read FID_REGIAO write FID_REGIAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: string read FNOME write FNOME;
  end;

implementation

constructor TREGIAO_MICRORREGIAO.Create;
begin

end;

destructor TREGIAO_MICRORREGIAO.Destroy;
begin

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TREGIAO_MICRORREGIAO)

end.
