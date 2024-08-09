unit ormbr.model.empresa;

interface

uses
  DB, 
  Classes, 
  SysUtils, 
  Generics.Collections, 

  /// orm 
  ormbr.model.cidade,
  ormbr.model.empresa_grupo,
  ormbr.model.estado,
  ormbr.model.pais,
  ormbr.types.blob, 
  ormbr.types.lazy, 
  ormbr.types.mapping, 
  ormbr.types.nullable, 
  ormbr.mapping.classes, 
  ormbr.mapping.register, 
  ormbr.mapping.attributes; 

type
  [Entity]
  [Table('EMPRESA', '')]
  [PrimaryKey('ID_EMPRESA', NotInc, NoSort, False, 'Chave primária')]
  TEMPRESA = class
  private
    { Private declarations } 
    FID_EMPRESA: Integer;
    FID_EMPRESA_GRUPO: Nullable<Integer>;
    FINATIVO: Nullable<String>;
    FNOME: Nullable<String>;
    FFANTASIA: Nullable<String>;
    FSIGLA: Nullable<String>;
    FCNPJ: Nullable<String>;
    FIE: Nullable<String>;
    FID_ENQUADRAMENTO: Nullable<Integer>;
    FDATA_FUNDACAO: Nullable<TDateTime>;
    FLOGRADOURO: Nullable<String>;
    FNUMERO: Nullable<String>;
    FCOMPLEMENTO: Nullable<String>;
    FBAIRRO: Nullable<String>;
    FCEP: Nullable<String>;
    FID_CIDADE: Nullable<String>;
    FID_ESTADO: Nullable<String>;
    FID_PAIS: Nullable<String>;
    FTEL1_ROT: Nullable<String>;
    FTEL1_NUM: Nullable<String>;
    FTEL2_ROT: Nullable<String>;
    FTEL2_NUM: Nullable<String>;
    FTEL3_ROT: Nullable<String>;
    FTEL3_NUM: Nullable<String>;
    FEMAIL: Nullable<String>;
    FEMAIL_NFE: Nullable<String>;
    FEMAIL_PED: Nullable<String>;
    FLOGOTIPO: TBlob;
    FORCAMENTO_PASTA: Nullable<String>;
    FORCAMENTO_OBSER: Nullable<String>;

    FCIDADE_0:  TCIDADE  ;
    FEMPRESA_GRUPO_1:  TEMPRESA_GRUPO  ;
    FESTADO_2:  TESTADO  ;
    FPAIS_3:  TPAIS  ;
  public 
    { Public declarations } 
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_EMPRESA', ftInteger)]
    [Dictionary('ID_EMPRESA', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_EMPRESA: Integer read FID_EMPRESA write FID_EMPRESA;

    [Column('ID_EMPRESA_GRUPO', ftInteger)]
    [ForeignKey('FK_EMPRESA_1', 'ID_EMPRESA_GRUPO', 'EMPRESA_GRUPO', 'ID_GRUPO_EMPRESA', SetNull, SetNull)]
    [Dictionary('ID_EMPRESA_GRUPO', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_EMPRESA_GRUPO: Nullable<Integer> read FID_EMPRESA_GRUPO write FID_EMPRESA_GRUPO;

    [Column('INATIVO', ftString, 1)]
    [Dictionary('INATIVO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property INATIVO: Nullable<String> read FINATIVO write FINATIVO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;

    [Column('FANTASIA', ftString, 50)]
    [Dictionary('FANTASIA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property FANTASIA: Nullable<String> read FFANTASIA write FFANTASIA;

    [Column('SIGLA', ftString, 5)]
    [Dictionary('SIGLA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property SIGLA: Nullable<String> read FSIGLA write FSIGLA;

    [Column('CNPJ', ftString, 14)]
    [Dictionary('CNPJ', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CNPJ: Nullable<String> read FCNPJ write FCNPJ;

    [Column('IE', ftString, 20)]
    [Dictionary('IE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property IE: Nullable<String> read FIE write FIE;

    [Column('ID_ENQUADRAMENTO', ftInteger)]
    [Dictionary('ID_ENQUADRAMENTO', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_ENQUADRAMENTO: Nullable<Integer> read FID_ENQUADRAMENTO write FID_ENQUADRAMENTO;

    [Column('DATA_FUNDACAO', ftDateTime)]
    [Dictionary('DATA_FUNDACAO', 'Mensagem de validação', '', '', '', taCenter)]
    property DATA_FUNDACAO: Nullable<TDateTime> read FDATA_FUNDACAO write FDATA_FUNDACAO;

    [Column('LOGRADOURO', ftString, 100)]
    [Dictionary('LOGRADOURO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property LOGRADOURO: Nullable<String> read FLOGRADOURO write FLOGRADOURO;

    [Column('NUMERO', ftString, 10)]
    [Dictionary('NUMERO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NUMERO: Nullable<String> read FNUMERO write FNUMERO;

    [Column('COMPLEMENTO', ftString, 50)]
    [Dictionary('COMPLEMENTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COMPLEMENTO: Nullable<String> read FCOMPLEMENTO write FCOMPLEMENTO;

    [Column('BAIRRO', ftString, 50)]
    [Dictionary('BAIRRO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property BAIRRO: Nullable<String> read FBAIRRO write FBAIRRO;

    [Column('CEP', ftString, 14)]
    [Dictionary('CEP', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CEP: Nullable<String> read FCEP write FCEP;

    [Column('ID_CIDADE', ftString, 7)]
    [ForeignKey('FK_EMPRESA_2', 'ID_CIDADE', 'CIDADE', 'ID_CIDADE', SetNull, SetNull)]
    [Dictionary('ID_CIDADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_CIDADE: Nullable<String> read FID_CIDADE write FID_CIDADE;

    [Column('ID_ESTADO', ftString, 5)]
    [ForeignKey('FK_EMPRESA_3', 'ID_ESTADO', 'ESTADO', 'ID_ESTADO', SetNull, SetNull)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ESTADO: Nullable<String> read FID_ESTADO write FID_ESTADO;

    [Column('ID_PAIS', ftString, 5)]
    [ForeignKey('FK_EMPRESA_4', 'ID_PAIS', 'PAIS', 'ID_PAIS', SetNull, SetNull)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS: Nullable<String> read FID_PAIS write FID_PAIS;

    [Column('TEL1_ROT', ftString, 20)]
    [Dictionary('TEL1_ROT', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL1_ROT: Nullable<String> read FTEL1_ROT write FTEL1_ROT;

    [Column('TEL1_NUM', ftString, 20)]
    [Dictionary('TEL1_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL1_NUM: Nullable<String> read FTEL1_NUM write FTEL1_NUM;

    [Column('TEL2_ROT', ftString, 20)]
    [Dictionary('TEL2_ROT', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL2_ROT: Nullable<String> read FTEL2_ROT write FTEL2_ROT;

    [Column('TEL2_NUM', ftString, 20)]
    [Dictionary('TEL2_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL2_NUM: Nullable<String> read FTEL2_NUM write FTEL2_NUM;

    [Column('TEL3_ROT', ftString, 20)]
    [Dictionary('TEL3_ROT', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL3_ROT: Nullable<String> read FTEL3_ROT write FTEL3_ROT;

    [Column('TEL3_NUM', ftString, 20)]
    [Dictionary('TEL3_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL3_NUM: Nullable<String> read FTEL3_NUM write FTEL3_NUM;

    [Column('EMAIL', ftString, 100)]
    [Dictionary('EMAIL', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL: Nullable<String> read FEMAIL write FEMAIL;

    [Column('EMAIL_NFE', ftString, 100)]
    [Dictionary('EMAIL_NFE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL_NFE: Nullable<String> read FEMAIL_NFE write FEMAIL_NFE;

    [Column('EMAIL_PED', ftString, 100)]
    [Dictionary('EMAIL_PED', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL_PED: Nullable<String> read FEMAIL_PED write FEMAIL_PED;

    [Column('LOGOTIPO', ftBlob)]
    [Dictionary('LOGOTIPO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property LOGOTIPO: TBlob read FLOGOTIPO write FLOGOTIPO;

    [Column('ORCAMENTO_PASTA', ftString, 200)]
    [Dictionary('ORCAMENTO_PASTA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ORCAMENTO_PASTA: Nullable<String> read FORCAMENTO_PASTA write FORCAMENTO_PASTA;

    [Column('ORCAMENTO_OBSER', ftString, 1000)]
    [Dictionary('ORCAMENTO_OBSER', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ORCAMENTO_OBSER: Nullable<String> read FORCAMENTO_OBSER write FORCAMENTO_OBSER;

    [Association(OneToOne,'ID_CIDADE','CIDADE','ID_CIDADE')]
    property CIDADE: TCIDADE read FCIDADE_0 write FCIDADE_0;

    [Association(OneToOne,'ID_EMPRESA_GRUPO','EMPRESA_GRUPO','ID_GRUPO_EMPRESA')]
    property EMPRESA_GRUPO: TEMPRESA_GRUPO read FEMPRESA_GRUPO_1 write FEMPRESA_GRUPO_1;

    [Association(OneToOne,'ID_ESTADO','ESTADO','ID_ESTADO')]
    property ESTADO: TESTADO read FESTADO_2 write FESTADO_2;

    [Association(OneToOne,'ID_PAIS','PAIS','ID_PAIS')]
    property PAIS: TPAIS read FPAIS_3 write FPAIS_3;

  end;

implementation

constructor TEMPRESA.Create;
begin
  FCIDADE_0 := TCIDADE.Create;
  FEMPRESA_GRUPO_1 := TEMPRESA_GRUPO.Create;
  FESTADO_2 := TESTADO.Create;
  FPAIS_3 := TPAIS.Create;
end;

destructor TEMPRESA.Destroy;
begin
  if Assigned(FCIDADE_0) then
    FCIDADE_0.Free;

  if Assigned(FEMPRESA_GRUPO_1) then
    FEMPRESA_GRUPO_1.Free;

  if Assigned(FESTADO_2) then
    FESTADO_2.Free;

  if Assigned(FPAIS_3) then
    FPAIS_3.Free;

  inherited;
end;

initialization
  TRegisterClass.RegisterEntity(TEMPRESA)

end.
