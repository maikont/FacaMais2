unit ormbr.model.cidade;

interface

uses
  DB, 
  Classes, 
  SysUtils, 
  Generics.Collections, 

  /// orm 
  ormbr.model.estado,
  ormbr.model.pais,
  ormbr.model.regiao_microrregiao,
  ormbr.types.blob, 
  ormbr.types.lazy, 
  ormbr.types.mapping, 
  ormbr.types.nullable, 
  ormbr.mapping.classes, 
  ormbr.mapping.register, 
  ormbr.mapping.attributes; 

type
  [Entity]
  [Table('CIDADE', '')]
  [PrimaryKey('ID_CIDADE', NotInc, NoSort, False, 'Chave primária')]
  TCIDADE = class
  private
    { Private declarations } 
    FID_CIDADE: String;
    FID_ESTADO: Nullable<String>;
    FID_PAIS: Nullable<String>;
    FID_MICRORREGIAO: Nullable<Integer>;
    FNOME: Nullable<String>;
    FCOD_CIDADE: Nullable<String>;

    FESTADO_0:  TESTADO  ;
    FPAIS_1:  TPAIS  ;
    FREGIAO_MICRORREGIAO_2:  TREGIAO_MICRORREGIAO  ;
  public 
    { Public declarations } 
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_CIDADE', ftString, 7)]
    [Dictionary('ID_CIDADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_CIDADE: String read FID_CIDADE write FID_CIDADE;

    [Column('ID_ESTADO', ftString, 5)]
    [ForeignKey('FK_CIDADE_1', 'ID_ESTADO', 'ESTADO', 'ID_ESTADO', SetNull, SetNull)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ESTADO: Nullable<String> read FID_ESTADO write FID_ESTADO;

    [Column('ID_PAIS', ftString, 5)]
    [ForeignKey('FK_CIDADE_2', 'ID_PAIS', 'PAIS', 'ID_PAIS', SetNull, SetNull)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS: Nullable<String> read FID_PAIS write FID_PAIS;

    [Column('ID_MICRORREGIAO', ftInteger)]
    [ForeignKey('FK_CIDADE_3', 'ID_MICRORREGIAO', 'REGIAO_MICRORREGIAO', 'ID_MICRORREGIAO', SetNull, SetNull)]
    [Dictionary('ID_MICRORREGIAO', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_MICRORREGIAO: Nullable<Integer> read FID_MICRORREGIAO write FID_MICRORREGIAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;

    [Column('COD_CIDADE', ftString, 10)]
    [Dictionary('COD_CIDADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COD_CIDADE: Nullable<String> read FCOD_CIDADE write FCOD_CIDADE;

    [Association(OneToOne,'ID_ESTADO','ESTADO','ID_ESTADO')]
    property ESTADO: TESTADO read FESTADO_0 write FESTADO_0;

    [Association(OneToOne,'ID_PAIS','PAIS','ID_PAIS')]
    property PAIS: TPAIS read FPAIS_1 write FPAIS_1;

    [Association(OneToOne,'ID_MICRORREGIAO','REGIAO_MICRORREGIAO','ID_MICRORREGIAO')]
    property REGIAO_MICRORREGIAO: TREGIAO_MICRORREGIAO read FREGIAO_MICRORREGIAO_2 write FREGIAO_MICRORREGIAO_2;

  end;

implementation

constructor TCIDADE.Create;
begin
  FESTADO_0 := TESTADO.Create;
  FPAIS_1 := TPAIS.Create;
  FREGIAO_MICRORREGIAO_2 := TREGIAO_MICRORREGIAO.Create;
end;

destructor TCIDADE.Destroy;
begin
  if Assigned(FESTADO_0) then
    FESTADO_0.Free;

  if Assigned(FPAIS_1) then
    FPAIS_1.Free;

  if Assigned(FREGIAO_MICRORREGIAO_2) then
    FREGIAO_MICRORREGIAO_2.Free;

  inherited;
end;

initialization
  TRegisterClass.RegisterEntity(TCIDADE)

end.
