unit ormbr.model.pais;

interface

uses
  DB, 
  Classes, 
  SysUtils, 
  Generics.Collections, 

  /// orm 
  ormbr.types.blob, 
  ormbr.types.lazy, 
  ormbr.types.mapping, 
  ormbr.types.nullable, 
  ormbr.mapping.classes, 
  ormbr.mapping.register, 
  ormbr.mapping.attributes; 

type
  [Entity]
  [Table('PAIS', '')]
  [PrimaryKey('ID_PAIS', NotInc, NoSort, False, 'Chave primária')]
  TPAIS = class
  private
    { Private declarations } 
    FID_PAIS: String;
    FABREVIACAO: Nullable<String>;
    FNOME: Nullable<String>;
    FCOD_SPED: Nullable<String>;
    FCOD_SISCOMEX: Nullable<String>;
  public 
    { Public declarations } 
    [Restrictions([NotNull])]
    [Column('ID_PAIS', ftString, 5)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS: String read FID_PAIS write FID_PAIS;

    [Column('ABREVIACAO', ftString, 10)]
    [Dictionary('ABREVIACAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ABREVIACAO: Nullable<String> read FABREVIACAO write FABREVIACAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;

    [Column('COD_SPED', ftString, 5)]
    [Dictionary('COD_SPED', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COD_SPED: Nullable<String> read FCOD_SPED write FCOD_SPED;

    [Column('COD_SISCOMEX', ftString, 5)]
    [Dictionary('COD_SISCOMEX', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COD_SISCOMEX: Nullable<String> read FCOD_SISCOMEX write FCOD_SISCOMEX;
  end;

implementation

initialization
  TRegisterClass.RegisterEntity(TPAIS)

end.
