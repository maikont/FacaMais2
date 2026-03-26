unit ormbr.model.regiao_microrregiao;

interface

uses
  DB, 
  Classes, 
  SysUtils, 
  Generics.Collections, 

  /// orm 
  ormbr.model.regiao,
  ormbr.types.blob, 
  ormbr.types.lazy, 
  ormbr.types.mapping, 
  ormbr.types.nullable, 
  ormbr.mapping.classes, 
  ormbr.mapping.register, 
  ormbr.mapping.attributes; 

type
  [Entity]
  [Table('REGIAO_MICRORREGIAO', '')]
  [PrimaryKey('ID_MICRORREGIAO', NotInc, NoSort, False, 'Chave primária')]
  TREGIAO_MICRORREGIAO = class
  private
    { Private declarations } 
    FID_MICRORREGIAO: Integer;
    FID_REGIAO: Nullable<Integer>;
    FNOME: Nullable<String>;

    FREGIAO_0:  TREGIAO  ;
  public 
    { Public declarations } 
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_MICRORREGIAO', ftInteger)]
    [Dictionary('ID_MICRORREGIAO', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_MICRORREGIAO: Integer read FID_MICRORREGIAO write FID_MICRORREGIAO;

    [Column('ID_REGIAO', ftInteger)]
    [ForeignKey('FK_REGIAO_MICRORREGIAO_1', 'ID_REGIAO', 'REGIAO', 'ID_REGIAO', SetNull, SetNull)]
    [Dictionary('ID_REGIAO', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_REGIAO: Nullable<Integer> read FID_REGIAO write FID_REGIAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;

    [Association(OneToOne,'ID_REGIAO','REGIAO','ID_REGIAO')]
    property REGIAO: TREGIAO read FREGIAO_0 write FREGIAO_0;

  end;

implementation

constructor TREGIAO_MICRORREGIAO.Create;
begin
  FREGIAO_0 := TREGIAO.Create;
end;

destructor TREGIAO_MICRORREGIAO.Destroy;
begin
  if Assigned(FREGIAO_0) then
    FREGIAO_0.Free;

  inherited;
end;

initialization
  TRegisterClass.RegisterEntity(TREGIAO_MICRORREGIAO)

end.
