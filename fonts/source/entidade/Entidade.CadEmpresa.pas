unit Entidade.CadEmpresa;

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
  [Table('CAD_EMPRESA', '')]
  [PrimaryKey('ID_EMPRESA',NotInc, NoSort, False, 'Chave primária')]
  TCAD_EMPRESA = class
  private
    { Private declarations }
    FID_EMPRESA: Integer;
    FINATIVO: string;
    FID_EMPRESA_GRUPO: Integer;
    FNOME: string;
    FFANTASIA: string;
    FSIGLA: string;
    FCNPJ: string;
    FIE: string;
    FID_ENQUADRAMENTO: Integer;
    FDATA_FUNDACAO: TDateTime;
    FLOGRADOURO: string;
    FNUMERO: string;
    FCOMPLEMENTO: string;
    FBAIRRO: string;
    FCEP: string;
    FID_CIDADE: Integer;
    FID_ESTADO: Integer;
    FID_PAIS: Integer;
    FTEL1_NUM: string;
    FTEL2_NUM: string;
    FTEL3_NUM: string;
    FEMAIL: string;
    FEMAIL_NFE: string;
    FEMAIL_PED: string;
    FLOGOTIPO: Nullable<TBlob>;
    FORCAMENTO_PASTA: string;
    FORCAMENTO_OBSER: string;
    FORCAMENTO_ARQ_PREFIX: string;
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
    [Dictionary('ID_EMPRESA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_EMPRESA: Integer read FID_EMPRESA write FID_EMPRESA;

    [Column('INATIVO', ftString, 1)]
    [Dictionary('INATIVO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property INATIVO: string read FINATIVO write FINATIVO;

    [Column('ID_EMPRESA_GRUPO', ftInteger)]
    [ForeignKey('FK_CAD_EMPRESA_GRUPO','ID_EMPRESA_GRUPO','CAD_EMPRESA_GRUPO','ID_EMPRESA_GRUPO',None,None)]
    [Dictionary('ID_EMPRESA_GRUPO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_EMPRESA_GRUPO: Integer read FID_EMPRESA_GRUPO write FID_EMPRESA_GRUPO;

    [Column('NOME', ftString, 60)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: string read FNOME write FNOME;

    [Column('FANTASIA', ftString, 30)]
    [Dictionary('FANTASIA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property FANTASIA: string read FFANTASIA write FFANTASIA;

    [Column('SIGLA', ftString, 5)]
    [Dictionary('SIGLA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property SIGLA: string read FSIGLA write FSIGLA;

    [Column('CNPJ', ftString, 14)]
    [Dictionary('CNPJ', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CNPJ: string read FCNPJ write FCNPJ;

    [Column('IE', ftString, 14)]
    [Dictionary('IE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property IE: string read FIE write FIE;

    [Column('ID_ENQUADRAMENTO', ftInteger)]
    [Dictionary('ID_ENQUADRAMENTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ENQUADRAMENTO: Integer read FID_ENQUADRAMENTO write FID_ENQUADRAMENTO;

    [Column('DATA_FUNDACAO', ftDateTime)]
    [Dictionary('DATA_FUNDACAO', 'Mensagem de validação', '', '', '', taRightJustify)]
    property DATA_FUNDACAO: TDateTime read FDATA_FUNDACAO write FDATA_FUNDACAO;

    [Column('LOGRADOURO', ftString, 60)]
    [Dictionary('LOGRADOURO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property LOGRADOURO: string read FLOGRADOURO write FLOGRADOURO;

    [Column('NUMERO', ftString, 10)]
    [Dictionary('NUMERO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NUMERO: string read FNUMERO write FNUMERO;

    [Column('COMPLEMENTO', ftString, 60)]
    [Dictionary('COMPLEMENTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COMPLEMENTO: string read FCOMPLEMENTO write FCOMPLEMENTO;

    [Column('BAIRRO', ftString, 60)]
    [Dictionary('BAIRRO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property BAIRRO: string read FBAIRRO write FBAIRRO;

    [Column('CEP', ftString, 8)]
    [Dictionary('CEP', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CEP: string read FCEP write FCEP;

    [Column('ID_CIDADE', ftInteger)]
    [Dictionary('ID_CIDADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_CIDADE: Integer read FID_CIDADE write FID_CIDADE;

    [Column('ID_ESTADO', ftInteger)]
    [Dictionary('ID_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_ESTADO: Integer read FID_ESTADO write FID_ESTADO;

    [Column('ID_PAIS', ftInteger)]
    [Dictionary('ID_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS: Integer read FID_PAIS write FID_PAIS;

    [Column('TEL1_NUM', ftString, 14)]
    [Dictionary('TEL1_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL1_NUM: string read FTEL1_NUM write FTEL1_NUM;

    [Column('TEL2_NUM', ftString, 14)]
    [Dictionary('TEL2_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL2_NUM: string read FTEL2_NUM write FTEL2_NUM;

    [Column('TEL3_NUM', ftString, 14)]
    [Dictionary('TEL3_NUM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TEL3_NUM: string read FTEL3_NUM write FTEL3_NUM;

    [Column('EMAIL', ftString, 60)]
    [Dictionary('EMAIL', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL: string read FEMAIL write FEMAIL;

    [Column('EMAIL_NFE', ftString, 60)]
    [Dictionary('EMAIL_NFE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL_NFE: string read FEMAIL_NFE write FEMAIL_NFE;

    [Column('EMAIL_PED', ftString, 60)]
    [Dictionary('EMAIL_PED', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL_PED: string read FEMAIL_PED write FEMAIL_PED;

    [Column('LOGOTIPO', ftBlob)]
    [Dictionary('LOGOTIPO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property LOGOTIPO: Nullable<TBlob> read FLOGOTIPO write FLOGOTIPO;

    [Column('ORCAMENTO_PASTA', ftString, 200)]
    [Dictionary('ORCAMENTO_PASTA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ORCAMENTO_PASTA: string read FORCAMENTO_PASTA write FORCAMENTO_PASTA;

    [Column('ORCAMENTO_OBSER', ftString, 1000)]
    [Dictionary('ORCAMENTO_OBSER', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ORCAMENTO_OBSER: string read FORCAMENTO_OBSER write FORCAMENTO_OBSER;

    [Column('ORCAMENTO_ARQ_PREFIX', ftString, 10)]
    [Dictionary('ORCAMENTO_ARQ_PREFIX', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ORCAMENTO_ARQ_PREFIX: string read FORCAMENTO_ARQ_PREFIX write FORCAMENTO_ARQ_PREFIX;

    [Column('CTO_COM', ftBCD, 15, 2)]
    [Dictionary('CTO_COM', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property CTO_COM: Double read FCTO_COM write FCTO_COM;

    [Column('CTO_FIN', ftBCD, 15, 2)]
    [Dictionary('CTO_FIN', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property CTO_FIN: Double read FCTO_FIN write FCTO_FIN;

    [Column('CTO_FRETE', ftBCD, 15, 2)]
    [Dictionary('CTO_FRETE', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property CTO_FRETE: Double read FCTO_FRETE write FCTO_FRETE;

    [Column('CTO_LUCRO', ftBCD, 15, 2)]
    [Dictionary('CTO_LUCRO', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property CTO_LUCRO: Double read FCTO_LUCRO write FCTO_LUCRO;

    [Column('CTO_MAR_NEG', ftBCD, 15, 2)]
    [Dictionary('CTO_MAR_NEG', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property CTO_MAR_NEG: Double read FCTO_MAR_NEG write FCTO_MAR_NEG;

    [Column('CTO_OPER', ftBCD, 15, 2)]
    [Dictionary('CTO_OPER', 'Mensagem de validação', '0', '', '#,##0.00', taRightJustify)]
    property CTO_OPER: Double read FCTO_OPER write FCTO_OPER;
  end;

implementation

constructor TCAD_EMPRESA.Create;
begin

end;

destructor TCAD_EMPRESA.Destroy;
begin

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TCAD_EMPRESA)

end.
