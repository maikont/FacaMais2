unit Entidade.PESSOA_REP_COMISSAO;

interface

uses
  DB, 
  Classes, 
  SysUtils, 
  Generics.Collections, 

  /// orm 
  ormbr.types.blob,
  ormbr.types.lazy,
  dbcbr.types.mapping,
  ormbr.types.nullable,
  dbcbr.mapping.classes,
  dbcbr.mapping.register,
  dbcbr.mapping.attributes;

type
  [Entity]
  [Table('PESSOA_REP_COMISSAO', '')]
  [PrimaryKey('ID', NotInc, NoSort, False, 'Chave primária')]
  [PrimaryKey('ID_PESSOA', NotInc, NoSort, False, 'Chave primária')]
  TGLink_PESSOA_REP_COMISSAO = class
  private
    { Private declarations } 
    FID: Integer;
    FID_PESSOA: Integer;
    FDATA_EMIS_INI: Nullable<TDateTime>;
    FDATA_EMIS_FIN: Nullable<TDateTime>;
    FLIB_FAT: Nullable<Double>;
    FLIB_LIQ: Nullable<Double>;
  public 
    { Public declarations } 
    [Restrictions([NotNull])]
    [Column('ID', ftInteger)]
    [Dictionary('ID', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID: Integer read FID write FID;

    [Restrictions([NotNull])]
    [Column('ID_PESSOA', ftInteger)]
    [Dictionary('ID_PESSOA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PESSOA: Integer read FID_PESSOA write FID_PESSOA;

    [Column('DATA_EMIS_INI', ftDateTime)]
    [Dictionary('DATA_EMIS_INI', 'Mensagem de validação', '', '', '!99/99/9999;0;', taLeftJustify)]
    property DATA_EMIS_INI: Nullable<TDateTime> read FDATA_EMIS_INI write FDATA_EMIS_INI;

    [Column('DATA_EMIS_FIN', ftDateTime)]
    [Dictionary('DATA_EMIS_FIN', 'Mensagem de validação', '', '', '!99/99/9999;0;', taLeftJustify)]
    property DATA_EMIS_FIN: Nullable<TDateTime> read FDATA_EMIS_FIN write FDATA_EMIS_FIN;

    [Column('LIB_FAT', ftFloat)]
    [Dictionary('LIB_FAT', 'Mensagem de validação', '0', '#,##0.00', '', taRightJustify)]
    property LIB_FAT: Nullable<Double> read FLIB_FAT write FLIB_FAT;

    [Column('LIB_LIQ', ftFloat)]
    [Dictionary('LIB_LIQ', 'Mensagem de validação', '0', '#,##0.00', '', taRightJustify)]
    property LIB_LIQ: Nullable<Double> read FLIB_LIQ write FLIB_LIQ;
  end;

implementation

initialization
  TRegisterClass.RegisterEntity(TGLink_PESSOA_REP_COMISSAO)

end.
