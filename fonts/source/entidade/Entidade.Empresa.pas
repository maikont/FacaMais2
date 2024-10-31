unit Entidade.Empresa;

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
  [Table('EMPRESA', '')]
  [PrimaryKey('ID_EMPRESA',NotInc, NoSort, False, 'Chave primária')]
  TEMPRESA = class
  private
    { Private declarations }
    FID_EMPRESA: Integer;
    FID_EMPRESA_GRUPO: Integer;
    FINATIVO: String;
    FNOME: String;
    FFANTASIA: String;
    FSIGLA: String;
    FCNPJ: String;
    FIE: String;
    FID_ENQUADRAMENTO: Integer;
    FDATA_FUNDACAO: TDateTime;
    FLOGRADOURO: String;
    FNUMERO: String;
    FCOMPLEMENTO: String;
    FBAIRRO: String;
    FCEP: String;
    FID_CIDADE: Integer;
    FID_ESTADO: Integer;
    FID_PAIS: Integer;
    FTEL1_ROT: String;
    FTEL1_NUM: String;
    FTEL2_ROT: String;
    FTEL2_NUM: String;
    FTEL3_ROT: String;
    FTEL3_NUM: String;
    FEMAIL: String;
    FEMAIL_NFE: String;
    FEMAIL_PED: String;
    FLOGOTIPO: TBlob;
    FORCAMENTO_PASTA: String;
    FORCAMENTO_OBSER: String;
    FORCAMENTO_ARQ_PREFIX: String;
    FCTO_COM: Double;
    FCTO_FIN: Double;
    FCTO_FRETE: Double;
    FCTO_LUCRO: Double;
    FCTO_MAR_NEG: Double;
    FCTO_OPER: Double;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_EMPRESA', ftInteger)]
    //[Dictionary(DisplayLabel,ConstraintErrorMessage,DefaultExpression,DisplayFormat,EditMask,Alignment)]
    [Dictionary('ID_EMPRESA', 'Mensagem de validação', '', '0000', '', taLeftJustify)]
    property ID_EMPRESA: Integer read FID_EMPRESA write FID_EMPRESA;

    [Column('ID_EMPRESA_GRUPO', ftInteger)]
    [Dictionary('ID_EMPRESA_GRUPO', 'Mensagem de validação', '', '0000', '', taLeftJustify)]
    property ID_EMPRESA_GRUPO: Integer read FID_EMPRESA_GRUPO write FID_EMPRESA_GRUPO;

    [Column('INATIVO', ftString, 1)]
    [Dictionary('INATIVO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property INATIVO: String read FINATIVO write FINATIVO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: String read FNOME write FNOME;

    [Column('FANTASIA', ftString, 50)]
    [Dictionary('FANTASIA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property FANTASIA: String read FFANTASIA write FFANTASIA;

    [Column('SIGLA', ftString, 5)]
    [Dictionary('SIGLA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property SIGLA: String read FSIGLA write FSIGLA;

    [Column('CNPJ', ftString, 14)]
//    [Dictionary('CNPJ', 'Mensagem de validação', '', '', '!99.999.999/9999-99;0;', taLeftJustify)]
    [Dictionary('CNPJ', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CNPJ: String read FCNPJ write FCNPJ;

    [Column('IE', ftString, 20)]
    [Dictionary('IE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property IE: String read FIE write FIE;

    [Column('ID_ENQUADRAMENTO', ftInteger)]
    [Dictionary('ID_ENQUADRAMENTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ENQUADRAMENTO: Integer read FID_ENQUADRAMENTO write FID_ENQUADRAMENTO;

    [Column('DATA_FUNDACAO', ftDateTime)]
    [Dictionary('DATA_FUNDACAO', 'Mensagem de validação', '', '', '', taRightJustify)]
    property DATA_FUNDACAO: TDateTime read FDATA_FUNDACAO write FDATA_FUNDACAO;

    [Column('LOGRADOURO', ftString, 100)]
    [Dictionary('LOGRADOURO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property LOGRADOURO: String read FLOGRADOURO write FLOGRADOURO;

    [Column('NUMERO', ftString, 10)]
    [Dictionary('NUMERO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NUMERO: String read FNUMERO write FNUMERO;

    [Column('COMPLEMENTO', ftString, 50)]
    [Dictionary('COMPLEMENTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COMPLEMENTO: String read FCOMPLEMENTO write FCOMPLEMENTO;

    [Column('BAIRRO', ftString, 50)]
    [Dictionary('BAIRRO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property BAIRRO: String read FBAIRRO write FBAIRRO;

    [Column('CEP', ftString, 14)]
//    [Dictionary('CEP', 'Mensagem de validação', '', '', '!99.999-999;0;', taLeftJustify)]
    [Dictionary('CEP', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CEP: String read FCEP write FCEP;

    [Column('ID_CIDADE', ftInteger)]
    [Dictionary('ID_CIDADE', 'Mensagem de validação', '', '0000000', '', taLeftJustify)]
    property ID_CIDADE: Integer read FID_CIDADE write FID_CIDADE;

    [Column('ID_ESTADO', ftInteger)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '00', '', taLeftJustify)]
    property ID_ESTADO: Integer read FID_ESTADO write FID_ESTADO;

    [Column('ID_PAIS', ftInteger)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '0000', '', taLeftJustify)]
    property ID_PAIS: Integer read FID_PAIS write FID_PAIS;

    [Column('TEL1_ROT', ftString, 20)]
    [Dictionary('TEL1_ROT', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL1_ROT: String read FTEL1_ROT write FTEL1_ROT;

    [Column('TEL1_NUM', ftString, 20)]
    [Dictionary('TEL1_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL1_NUM: String read FTEL1_NUM write FTEL1_NUM;

    [Column('TEL2_ROT', ftString, 20)]
    [Dictionary('TEL2_ROT', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL2_ROT: String read FTEL2_ROT write FTEL2_ROT;

    [Column('TEL2_NUM', ftString, 20)]
    [Dictionary('TEL2_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL2_NUM: String read FTEL2_NUM write FTEL2_NUM;

    [Column('TEL3_ROT', ftString, 20)]
    [Dictionary('TEL3_ROT', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL3_ROT: String read FTEL3_ROT write FTEL3_ROT;

    [Column('TEL3_NUM', ftString, 20)]
    [Dictionary('TEL3_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL3_NUM: String read FTEL3_NUM write FTEL3_NUM;

    [Column('EMAIL', ftString, 100)]
    [Dictionary('EMAIL', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL: String read FEMAIL write FEMAIL;

    [Column('EMAIL_NFE', ftString, 100)]
    [Dictionary('EMAIL_NFE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL_NFE: String read FEMAIL_NFE write FEMAIL_NFE;

    [Column('EMAIL_PED', ftString, 100)]
    [Dictionary('EMAIL_PED', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL_PED: String read FEMAIL_PED write FEMAIL_PED;

    [Column('LOGOTIPO', ftBlob)]
    [Dictionary('LOGOTIPO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property LOGOTIPO: TBlob read FLOGOTIPO write FLOGOTIPO;

    [Column('ORCAMENTO_PASTA', ftString, 200)]
    [Dictionary('ORCAMENTO_PASTA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ORCAMENTO_PASTA: String read FORCAMENTO_PASTA write FORCAMENTO_PASTA;

    [Column('ORCAMENTO_OBSER', ftString, 1000)]
    [Dictionary('ORCAMENTO_OBSER', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ORCAMENTO_OBSER: String read FORCAMENTO_OBSER write FORCAMENTO_OBSER;

    [Column('ORCAMENTO_ARQ_PREFIX', ftString, 10)]
    [Dictionary('ORCAMENTO_ARQ_PREFIX', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ORCAMENTO_ARQ_PREFIX: String read FORCAMENTO_ARQ_PREFIX write FORCAMENTO_ARQ_PREFIX;

    [Column('CTO_COM', ftBCD, 15, 2)]
    [Dictionary('CTO_COM', 'Mensagem de validação', '0', '#,##0.00', '', taLeftJustify)]
    property CTO_COM: Double read FCTO_COM write FCTO_COM;

    [Column('CTO_FIN', ftBCD, 15, 2)]
    [Dictionary('CTO_FIN', 'Mensagem de validação', '0', '#,##0.00', '', taLeftJustify)]
    property CTO_FIN: Double read FCTO_FIN write FCTO_FIN;

    [Column('CTO_FRETE', ftBCD, 15, 2)]
    [Dictionary('CTO_FRETE', 'Mensagem de validação', '0', '#,##0.00', '', taLeftJustify)]
    property CTO_FRETE: Double read FCTO_FRETE write FCTO_FRETE;

    [Column('CTO_LUCRO', ftBCD, 15, 2)]
    [Dictionary('CTO_LUCRO', 'Mensagem de validação', '0', '#,##0.00', '', taLeftJustify)]
    property CTO_LUCRO: Double read FCTO_LUCRO write FCTO_LUCRO;

    [Column('CTO_MAR_NEG', ftBCD, 15, 2)]
    [Dictionary('CTO_MAR_NEG', 'Mensagem de validação', '0', '#,##0.00', '', taLeftJustify)]
    property CTO_MAR_NEG: Double read FCTO_MAR_NEG write FCTO_MAR_NEG;

    [Column('CTO_OPER', ftBCD, 15, 2)]
    [Dictionary('CTO_OPER', 'Mensagem de validação', '0', '#,##0.00', '', taLeftJustify)]
    property CTO_OPER: Double read FCTO_OPER write FCTO_OPER;
  end;

implementation

constructor TEMPRESA.Create;
begin

end;

destructor TEMPRESA.Destroy;
begin

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TEMPRESA)

end.
