unit ormbr.model.regiao;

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
  [Table('REGIAO', '')]
  [PrimaryKey('ID_REGIAO', NotInc, NoSort, False, 'Chave primária')]
  TREGIAO = class
  private
    { Private declarations } 
    FID_REGIAO: Integer;
    FNOME: Nullable<String>;
  public 
    { Public declarations } 
    [Restrictions([NotNull])]
    [Column('ID_REGIAO', ftInteger)]
    [Dictionary('ID_REGIAO', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_REGIAO: Integer read FID_REGIAO write FID_REGIAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;
  end;

implementation

initialization
  TRegisterClass.RegisterEntity(TREGIAO)

end.
