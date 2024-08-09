unit ormbr.model.estado_icms;

interface

uses
  DB, 
  Classes, 
  SysUtils, 
  Generics.Collections, 

  /// orm 
  ormbr.model.estado,
  ormbr.types.blob, 
  ormbr.types.lazy, 
  ormbr.types.mapping, 
  ormbr.types.nullable, 
  ormbr.mapping.classes, 
  ormbr.mapping.register, 
  ormbr.mapping.attributes; 

type
  [Entity]
  [Table('ESTADO_ICMS', '')]
  [PrimaryKey('ID_ESTADO', NotInc, NoSort, False, 'Chave primária')]
  [PrimaryKey('ID_DESTINO', NotInc, NoSort, False, 'Chave primária')]
  TESTADO_ICMS = class
  private
    { Private declarations } 
    FID_ESTADO: String;
    FID_DESTINO: String;
    FALIQUOTA: Nullable<Double>;
    FALIQUOTA_ISENTO: Nullable<Double>;

    FESTADO_0:  TESTADO  ;
    FESTADO_1:  TESTADO  ;
  public 
    { Public declarations } 
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_ESTADO', ftString, 5)]
    [ForeignKey('FK_ESTADO_ICMS_1', 'ID_ESTADO', 'ESTADO', 'ID_ESTADO', SetNull, SetNull)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ESTADO: String read FID_ESTADO write FID_ESTADO;

    [Restrictions([NotNull])]
    [Column('ID_DESTINO', ftString, 5)]
    [ForeignKey('FK_ESTADO_ICMS_2', 'ID_DESTINO', 'ESTADO', 'ID_ESTADO', SetNull, SetNull)]
    [Dictionary('ID_DESTINO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_DESTINO: String read FID_DESTINO write FID_DESTINO;

    [Column('ALIQUOTA', ftBCD)]
    [Dictionary('ALIQUOTA', 'Mensagem de validação', '0', '', '', taRightJustify)]
    property ALIQUOTA: Nullable<Double> read FALIQUOTA write FALIQUOTA;

    [Column('ALIQUOTA_ISENTO', ftBCD)]
    [Dictionary('ALIQUOTA_ISENTO', 'Mensagem de validação', '0', '', '', taRightJustify)]
    property ALIQUOTA_ISENTO: Nullable<Double> read FALIQUOTA_ISENTO write FALIQUOTA_ISENTO;

    [Association(OneToOne,'ID_ESTADO','ESTADO','ID_ESTADO')]
    property ESTADO: TESTADO read FESTADO_0 write FESTADO_0;

    [Association(OneToOne,'ID_DESTINO','ESTADO','ID_ESTADO')]
    property ESTADO: TESTADO read FESTADO_1 write FESTADO_1;

  end;

implementation

constructor TESTADO_ICMS.Create;
begin
  FESTADO_0 := TESTADO.Create;
  FESTADO_1 := TESTADO.Create;
end;

destructor TESTADO_ICMS.Destroy;
begin
  if Assigned(FESTADO_0) then
    FESTADO_0.Free;

  if Assigned(FESTADO_1) then
    FESTADO_1.Free;

  inherited;
end;

initialization
  TRegisterClass.RegisterEntity(TESTADO_ICMS)

end.
