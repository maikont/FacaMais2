unit Entidade.CondPagtoDia;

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
  [Table('COND_PAGTO_DIA', '')]
  [PrimaryKey('ID_COND_PAGTO_DIA',NotInc, NoSort, False, 'Chave primária')]
  TCOND_PAGTO_DIA = class
  private
    { Private declarations }
    FID_COND_PAGTO_DIA: Integer;
    FID_COND_PAGTO: Integer;
    FDIAS: Integer;
    FPERCENTUAL: Double;
  public
    { Public declarations }
    //constructor Create;
    //destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_COND_PAGTO_DIA', ftInteger)]
    [Dictionary('ID_COND_PAGTO_DIA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_COND_PAGTO_DIA: Integer read FID_COND_PAGTO_DIA write FID_COND_PAGTO_DIA;

    [Restrictions([NotNull])]
    [Column('ID_COND_PAGTO', ftInteger)]
    [ForeignKey('FK_COND_PAGTO_DIA_1','ID_COND_PAGTO','COND_PAGTO','ID_COND_PAGTO',None,None)]
    [Dictionary('ID_COND_PAGTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_COND_PAGTO: Integer read FID_COND_PAGTO write FID_COND_PAGTO;

    [Column('DIAS', ftInteger)]
    [Dictionary('DIAS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property DIAS: Integer read FDIAS write FDIAS;

    [Column('PERCENTUAL', ftBCD, 15, 2)]
    [Dictionary('PERCENTUAL', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property PERCENTUAL: Double read FPERCENTUAL write FPERCENTUAL;

  end;

implementation

initialization
  TRegisterClass.RegisterEntity(TCOND_PAGTO_DIA)

end.
