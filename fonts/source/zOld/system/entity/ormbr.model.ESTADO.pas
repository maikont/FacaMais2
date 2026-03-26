unit ormbr.model.estado;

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
  [Table('ESTADO', '')]
  [PrimaryKey('ID_ESTADO', NotInc, NoSort, False, 'Chave primária')]
  TESTADO = class
  private
    { Private declarations } 
    FID_ESTADO: String;
    FID_PAIS: Nullable<String>;
    FID_REGIAO: Nullable<Integer>;
    FNOME: Nullable<String>;
    FCOD_IBGE: Nullable<String>;
  public 
    { Public declarations } 
    [Restrictions([NotNull])]
    [Column('ID_ESTADO', ftString, 5)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ESTADO: String read FID_ESTADO write FID_ESTADO;

    [Column('ID_PAIS', ftString, 5)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS: Nullable<String> read FID_PAIS write FID_PAIS;

    [Column('ID_REGIAO', ftInteger)]
    [Dictionary('ID_REGIAO', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_REGIAO: Nullable<Integer> read FID_REGIAO write FID_REGIAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;

    [Column('COD_IBGE', ftString, 10)]
    [Dictionary('COD_IBGE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COD_IBGE: Nullable<String> read FCOD_IBGE write FCOD_IBGE;
  end;

implementation

initialization
  TRegisterClass.RegisterEntity(TESTADO)

end.
