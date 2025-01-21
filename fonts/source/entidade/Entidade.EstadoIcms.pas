unit Entidade.EstadoIcms;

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
  [Table('ESTADO_ICMS', '')]
  [PrimaryKey('ID_ESTADO,ID_DESTINO',NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_ESTADO,ID_DESTINO')]
  TESTADO_ICMS = class
  private
    { Private declarations }
    FID_ESTADO: Integer;
    FID_DESTINO: Integer;
    FALIQUOTA: Double;
    FALIQUOTA_ISENTO: Double;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_ESTADO', ftInteger)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ESTADO: Integer read FID_ESTADO write FID_ESTADO;

    [Restrictions([NotNull])]
    [Column('ID_DESTINO', ftInteger)]
    [Dictionary('ID_DESTINO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_DESTINO: Integer read FID_DESTINO write FID_DESTINO;

    [Column('ALIQUOTA', ftBCD, 15, 2)]
    [Dictionary('ALIQUOTA', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property ALIQUOTA: Double read FALIQUOTA write FALIQUOTA;

    [Column('ALIQUOTA_ISENTO', ftBCD, 15, 2)]
    [Dictionary('ALIQUOTA_ISENTO', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property ALIQUOTA_ISENTO: Double read FALIQUOTA_ISENTO write FALIQUOTA_ISENTO;
  end;

implementation

constructor TESTADO_ICMS.Create;
begin

end;

destructor TESTADO_ICMS.Destroy;
begin

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TESTADO_ICMS)

end.
