unit Entidade.Pessoa;

interface

uses
  Data.DB,
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes,
  dbcbr.mapping.register,
  dbcbr.types.mapping,
  Entidade.PessoaContato,
  Entidade.PessoaRep,
  Entidade.PessoaRepComissao,
  Generics.Collections,
  ormbr.types.blob,
  ormbr.types.lazy,
  ormbr.types.nullable,
  System.Classes,
  System.SysUtils;

type
  [Entity]
  [Table('PESSOA', '')]
  [PrimaryKey('ID', NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID')]
  TPESSOA = class
  private
    { Private declarations }
    FID: Integer;
    FFAIXA: Nullable<string>;
    FCODIGO: Nullable<string>;
    FUSUARIO_CADASTRO: Nullable<string>;
    FDATA_CADASTRO: Nullable<TDateTime>;
    FUSUARIO_ATUALIZACAO: Nullable<string>;
    FDATA_ATUALIZACAO: Nullable<TDateTime>;
    FNATUREZA_RELACAO: Nullable<string>;
    FEMPRESA_GRUPO: Nullable<string>;
    FCLIENTE: Nullable<string>;
    FFORNECEDOR: Nullable<string>;
    FTRANSPORTADORA: Nullable<string>;
    FREPRESENTANTE: Nullable<string>;
    FCOLABORADOR: Nullable<string>;
    FGLINK: Nullable<string>;
    FGMAX: Nullable<string>;
    FAGGILLE: Nullable<string>;
    FTIPO_PESSOA: Nullable<string>;
    FCNPJ_CPF: Nullable<string>;
    FIE_RG: Nullable<string>;
    FDATA_FUNDACAO: Nullable<TDateTime>;
    FENQUADRA_TRIBUTARIO: Nullable<Integer>;
    FRAZAO_SOCIAL: Nullable<string>;
    FFANTASIA: Nullable<string>;
    FEND_PRINC_LOGRADOURO: Nullable<string>;
    FEND_PRINC_NUMERO: Nullable<string>;
    FEND_PRINC_COMPLEMENTO: Nullable<string>;
    FEND_PRINC_BAIRRO: Nullable<string>;
    FEND_PRINC_CIDADE_IBGE: Nullable<string>;
    FEND_PRINC_CIDADE: Nullable<string>;
    FEND_PRINC_CEP: Nullable<string>;
    FEND_PRINC_ESTADO_SIGLA: Nullable<string>;
    FEND_PRINC_ESTADO: Nullable<string>;
    FEND_PRINC_PAIS_ID: Nullable<string>;
    FEND_PRINC_PAIS: Nullable<string>;
    FTELEFONE_1: Nullable<string>;
    FTELEFONE_2: Nullable<string>;
    FTELEFONE_3: Nullable<string>;
    FTELEFONE_4: Nullable<string>;
    FEMAIL: Nullable<string>;
    FID_REPRESENTANTE: Nullable<Integer>;
    FCOMISSAO: Nullable<Double>;
    FFATURAMENTO_CONTA_ORDEM: Nullable<string>;
    FEND_ENTRE_ID_PESSOA: Nullable<Integer>;
    FEND_ENTRE_LOGRADOURO: Nullable<string>;
    FEND_ENTRE_NUMERO: Nullable<string>;
    FEND_ENTRE_COMPLEMENTO: Nullable<string>;
    FEND_ENTRE_BAIRRO: Nullable<string>;
    FEND_ENTRE_CIDADE_IBGE: Nullable<string>;
    FEND_ENTRE_CIDADE: Nullable<string>;
    FEND_ENTRE_CEP: Nullable<string>;
    FEND_COBRA_ID_PESSOA: Nullable<Integer>;
    FEND_COBRA_LOGRADOURO: Nullable<string>;
    FEND_COBRA_NUMERO: Nullable<string>;
    FEND_COBRA_COMPLEMENTO: Nullable<string>;
    FEND_COBRA_BAIRRO: Nullable<string>;
    FEND_COBRA_CIDADE_IBGE: Nullable<string>;
    FEND_COBRA_CIDADE: Nullable<string>;
    FEND_COBRA_CEP: Nullable<string>;
    FID_TRANSPORTADORA: Nullable<Integer>;
    FTIPO_FRETE: Nullable<Integer>;
    FID_COBRANCA: Nullable<Integer>;
    FTIPO_COBRANCA: Nullable<Integer>;
    FID_COND_PGTO: Nullable<Integer>;
    FCOBRANCA_DESCRICAO: Nullable<string>;
    FNIVEL_FLX: Nullable<string>;
    FCONTA_FLX: Nullable<string>;
    FID_NIVEL_FLX: Nullable<string>;
    FID_CONTA_FLX: Nullable<string>;
    FMERCADO: Nullable<string>;
    FID_MERCADO: Nullable<string>;
    FCONTA_CPA: Nullable<string>;
    FID_CONTA_CPA: Nullable<string>;
    FPAIS_GRADE: Nullable<string>;
    FID_PAIS_GRADE: Nullable<string>;
    FEND_COBRA_COD_PESSOA: Nullable<string>;
    FEND_ENTRE_COD_PESSOA: Nullable<string>;
    //Associations
    FPessoaContato : TObjectList<TPESSOA_CONTATO>;
    FPessoaRep: TObjectList<TPESSOA_REP>;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;

    [Restrictions([NotNull])]
    [Column('ID', ftInteger)]
    [Dictionary('Id', 'Mensagem de validação', '', '000000', '', taLeftJustify)]
    property ID: Integer read FID write FID;

    [Column('FAIXA', ftString, 3)]
    [Dictionary('Faixa', 'Mensagem de validação', '', '', '000', taLeftJustify)]
    property FAIXA: Nullable<string> read FFAIXA write FFAIXA;

    [Column('CODIGO', ftString, 9)]
    [Dictionary('CODIGO', 'Mensagem de validação', '', '', '!999.999999;0;', taLeftJustify)]
    property CODIGO: Nullable<string> read FCODIGO write FCODIGO;

    [Column('USUARIO_CADASTRO', ftString, 20)]
    [Dictionary('USUARIO_CADASTRO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property USUARIO_CADASTRO: Nullable<string> read FUSUARIO_CADASTRO write FUSUARIO_CADASTRO;

    [Column('DATA_CADASTRO', ftDateTime)]
    [Dictionary('DATA_CADASTRO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property DATA_CADASTRO: Nullable<TDateTime> read FDATA_CADASTRO write FDATA_CADASTRO;

    [Column('USUARIO_ATUALIZACAO', ftString, 20)]
    [Dictionary('USUARIO_ATUALIZACAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property USUARIO_ATUALIZACAO: Nullable<string> read FUSUARIO_ATUALIZACAO write FUSUARIO_ATUALIZACAO;

    [Column('DATA_ATUALIZACAO', ftDateTime)]
    [Dictionary('DATA_ATUALIZACAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property DATA_ATUALIZACAO: Nullable<TDateTime> read FDATA_ATUALIZACAO write FDATA_ATUALIZACAO;

    [Column('NATUREZA_RELACAO', ftString)]
    [Dictionary('NATUREZA_RELACAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NATUREZA_RELACAO: Nullable<string> read FNATUREZA_RELACAO write FNATUREZA_RELACAO;

    [Column('EMPRESA_GRUPO', ftString, 1)]
    [Dictionary('EMPRESA_GRUPO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMPRESA_GRUPO: Nullable<string> read FEMPRESA_GRUPO write FEMPRESA_GRUPO;

    [Column('CLIENTE', ftString, 1)]
    [Dictionary('CLIENTE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CLIENTE: Nullable<string> read FCLIENTE write FCLIENTE;

    [Column('FORNECEDOR', ftString, 1)]
    [Dictionary('FORNECEDOR', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property FORNECEDOR: Nullable<string> read FFORNECEDOR write FFORNECEDOR;

    [Column('TRANSPORTADORA', ftString, 1)]
    [Dictionary('TRANSPORTADORA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TRANSPORTADORA: Nullable<string> read FTRANSPORTADORA write FTRANSPORTADORA;

    [Column('REPRESENTANTE', ftString, 1)]
    [Dictionary('REPRESENTANTE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property REPRESENTANTE: Nullable<string> read FREPRESENTANTE write FREPRESENTANTE;

    [Column('COLABORADOR', ftString, 1)]
    [Dictionary('COLAORADOR', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COLABORADOR: Nullable<string> read FCOLABORADOR write FCOLABORADOR;

    [Column('GLINK', ftString, 1)]
    [Dictionary('GLINK', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property GLINK: Nullable<string> read FGLINK write FGLINK;

    [Column('GMAX', ftString, 1)]
    [Dictionary('GMAX', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property GMAX: Nullable<string> read FGMAX write FGMAX;

    [Column('AGGILLE', ftString, 1)]
    [Dictionary('AGGILLE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property AGGILLE: Nullable<string> read FAGGILLE write FAGGILLE;

    [Column('TIPO_PESSOA', ftString, 1)]
    [Dictionary('TIPO_PESSOA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TIPO_PESSOA: Nullable<string> read FTIPO_PESSOA write FTIPO_PESSOA;

    [Column('CNPJ_CPF', ftString, 14)]
    [Dictionary('CNPJ/CPF', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CNPJ_CPF: Nullable<string> read FCNPJ_CPF write FCNPJ_CPF;

    [Column('IE_RG', ftString, 20)]
    [Dictionary('IE/RG', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property IE_RG: Nullable<string> read FIE_RG write FIE_RG;

    [Column('DATA_FUNDACAO', ftDateTime)]
    [Dictionary('DATA_FUNDACAO', 'Mensagem de validação', '', '', '!99/99/0000;0;', taLeftJustify)]
    property DATA_FUNDACAO: Nullable<TDateTime> read FDATA_FUNDACAO write FDATA_FUNDACAO;

    [Column('ENQUADRA_TRIBUTARIO', ftInteger)]
    [Dictionary('ENQUADRA_TRIBUTARIO', 'Mensagem de validação', '0', '', '', taLeftJustify)]
    property ENQUADRA_TRIBUTARIO: Nullable<Integer> read FENQUADRA_TRIBUTARIO write FENQUADRA_TRIBUTARIO;

    [Column('RAZAO_SOCIAL', ftString, 60)]
    [Dictionary('Razão Social', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property RAZAO_SOCIAL: Nullable<string> read FRAZAO_SOCIAL write FRAZAO_SOCIAL;

    [Column('FANTASIA', ftString, 30)]
    [Dictionary('Fantasia', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property FANTASIA: Nullable<string> read FFANTASIA write FFANTASIA;

    [Column('END_PRINC_LOGRADOURO', ftString, 60)]
    [Dictionary('END_PRINC_LOGRADOURO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_LOGRADOURO: Nullable<string> read FEND_PRINC_LOGRADOURO write FEND_PRINC_LOGRADOURO;

    [Column('END_PRINC_NUMERO', ftString, 20)]
    [Dictionary('END_PRINC_NUMERO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_NUMERO: Nullable<string> read FEND_PRINC_NUMERO write FEND_PRINC_NUMERO;

    [Column('END_PRINC_COMPLEMENTO', ftString, 30)]
    [Dictionary('END_PRINC_COMPLEMENTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_COMPLEMENTO: Nullable<string> read FEND_PRINC_COMPLEMENTO write FEND_PRINC_COMPLEMENTO;

    [Column('END_PRINC_BAIRRO', ftString, 60)]
    [Dictionary('END_PRINC_BAIRRO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_BAIRRO: Nullable<string> read FEND_PRINC_BAIRRO write FEND_PRINC_BAIRRO;

    [Column('END_PRINC_CIDADE_IBGE', ftString, 10)]
    [Dictionary('END_PRINC_CIDADE_IBGE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_CIDADE_IBGE: Nullable<string> read FEND_PRINC_CIDADE_IBGE write FEND_PRINC_CIDADE_IBGE;

    [Column('END_PRINC_CIDADE', ftString, 60)]
    [Dictionary('END_PRINC_CIDADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_CIDADE: Nullable<string> read FEND_PRINC_CIDADE write FEND_PRINC_CIDADE;

    [Column('END_PRINC_CEP', ftString, 10)]
    [Dictionary('END_PRINC_CEP', 'Mensagem de validação', '', '', '!99.999-999;0;', taLeftJustify)]
    property END_PRINC_CEP: Nullable<string> read FEND_PRINC_CEP write FEND_PRINC_CEP;

    [Column('END_PRINC_ESTADO_SIGLA', ftString, 2)]
    [Dictionary('END_PRINC_ESTADO_SIGLA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_ESTADO_SIGLA: Nullable<string> read FEND_PRINC_ESTADO_SIGLA write FEND_PRINC_ESTADO_SIGLA;

    [Column('END_PRINC_ESTADO', ftString, 60)]
    [Dictionary('END_PRINC_ESTADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_ESTADO: Nullable<string> read FEND_PRINC_ESTADO write FEND_PRINC_ESTADO;

    [Column('END_PRINC_PAIS_ID', ftString, 10)]
    [Dictionary('END_PRINC_PAIS_ID', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_PAIS_ID: Nullable<string> read FEND_PRINC_PAIS_ID write FEND_PRINC_PAIS_ID;

    [Column('END_PRINC_PAIS', ftString, 60)]
    [Dictionary('END_PRINC_PAIS', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_PRINC_PAIS: Nullable<string> read FEND_PRINC_PAIS write FEND_PRINC_PAIS;

    [Column('TELEFONE_1', ftString, 20)]
    [Dictionary('TELEFONE_1', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TELEFONE_1: Nullable<string> read FTELEFONE_1 write FTELEFONE_1;

    [Column('TELEFONE_2', ftString, 20)]
    [Dictionary('TELEFONE_2', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TELEFONE_2: Nullable<string> read FTELEFONE_2 write FTELEFONE_2;

    [Column('TELEFONE_3', ftString, 20)]
    [Dictionary('TELEFONE_3', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TELEFONE_3: Nullable<string> read FTELEFONE_3 write FTELEFONE_3;

    [Column('TELEFONE_4', ftString, 20)]
    [Dictionary('TELEFONE_4', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TELEFONE_4: Nullable<string> read FTELEFONE_4 write FTELEFONE_4;

    [Column('EMAIL', ftString, 100)]
    [Dictionary('EMAIL', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL: Nullable<string> read FEMAIL write FEMAIL;

    [Column('ID_REPRESENTANTE', ftInteger, 6)]
    [Dictionary('ID_REPRESENTANTE', 'Mensagem de validação', '', '000000', '', taLeftJustify)]
    property ID_REPRESENTANTE: Nullable<Integer> read FID_REPRESENTANTE write FID_REPRESENTANTE;

    [Column('COMISSAO', ftFloat)]
    [Dictionary('COMISSAO', 'Mensagem de validação', '0', '#,##0.00', '', taLeftJustify)]
    property COMISSAO: Nullable<Double> read FCOMISSAO write FCOMISSAO;

    [Column('FATURAMENTO_CONTA_ORDEM', ftString, 1)]
    [Dictionary('FATURAMENTO_CONTA_ORDEM', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property FATURAMENTO_CONTA_ORDEM: Nullable<string> read FFATURAMENTO_CONTA_ORDEM write FFATURAMENTO_CONTA_ORDEM;

    [Column('END_ENTRE_ID_PESSOA', ftInteger)]
    [Dictionary('END_ENTRE_ID_PESSOA', 'Mensagem de validação', '', '000000', '', taLeftJustify)]
    property END_ENTRE_ID_PESSOA: Nullable<Integer> read FEND_ENTRE_ID_PESSOA write FEND_ENTRE_ID_PESSOA;

    [Column('END_ENTRE_COD_PESSOA', ftString, 9)]
    [Dictionary('END_ENTRE_COD_PESSOA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_ENTRE_COD_PESSOA: Nullable<string> read FEND_ENTRE_COD_PESSOA write FEND_ENTRE_COD_PESSOA;

    [Column('END_ENTRE_LOGRADOURO', ftString, 60)]
    [Dictionary('END_ENTRE_LOGRADOURO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_ENTRE_LOGRADOURO: Nullable<string> read FEND_ENTRE_LOGRADOURO write FEND_ENTRE_LOGRADOURO;

    [Column('END_ENTRE_NUMERO', ftString, 20)]
    [Dictionary('END_ENTRE_NUMERO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_ENTRE_NUMERO: Nullable<string> read FEND_ENTRE_NUMERO write FEND_ENTRE_NUMERO;

    [Column('END_ENTRE_COMPLEMENTO', ftString, 30)]
    [Dictionary('END_ENTRE_COMPLEMENTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_ENTRE_COMPLEMENTO: Nullable<string> read FEND_ENTRE_COMPLEMENTO write FEND_ENTRE_COMPLEMENTO;

    [Column('END_ENTRE_BAIRRO', ftString, 60)]
    [Dictionary('END_ENTRE_BAIRRO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_ENTRE_BAIRRO: Nullable<string> read FEND_ENTRE_BAIRRO write FEND_ENTRE_BAIRRO;

    [Column('END_ENTRE_CIDADE_IBGE', ftString, 10)]
    [Dictionary('END_ENTRE_CIDADE_IBGE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_ENTRE_CIDADE_IBGE: Nullable<string> read FEND_ENTRE_CIDADE_IBGE write FEND_ENTRE_CIDADE_IBGE;

    [Column('END_ENTRE_CIDADE', ftString, 60)]
    [Dictionary('END_ENTRE_CIDADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_ENTRE_CIDADE: Nullable<string> read FEND_ENTRE_CIDADE write FEND_ENTRE_CIDADE;

    [Column('END_ENTRE_CEP', ftString, 10)]
    [Dictionary('END_ENTRE_CEP', 'Mensagem de validação', '', '', '!99.999-999;0;', taLeftJustify)]
    property END_ENTRE_CEP: Nullable<string> read FEND_ENTRE_CEP write FEND_ENTRE_CEP;

    [Column('END_COBRA_ID_PESSOA', ftInteger)]
    [Dictionary('END_COBRA_ID_PESSOA', 'Mensagem de validação', '', '000000', '', taLeftJustify)]
    property END_COBRA_ID_PESSOA: Nullable<Integer> read FEND_COBRA_ID_PESSOA write FEND_COBRA_ID_PESSOA;

    [Column('END_COBRA_COD_PESSOA', ftString, 9)]
    [Dictionary('END_COBRA_COD_PESSOA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_COBRA_COD_PESSOA: Nullable<string> read FEND_COBRA_COD_PESSOA write FEND_COBRA_COD_PESSOA;

    [Column('END_COBRA_LOGRADOURO', ftString, 60)]
    [Dictionary('END_COBRA_LOGRADOURO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_COBRA_LOGRADOURO: Nullable<string> read FEND_COBRA_LOGRADOURO write FEND_COBRA_LOGRADOURO;

    [Column('END_COBRA_NUMERO', ftString, 20)]
    [Dictionary('END_COBRA_NUMERO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_COBRA_NUMERO: Nullable<string> read FEND_COBRA_NUMERO write FEND_COBRA_NUMERO;

    [Column('END_COBRA_COMPLEMENTO', ftString, 30)]
    [Dictionary('END_COBRA_COMPLEMENTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_COBRA_COMPLEMENTO: Nullable<string> read FEND_COBRA_COMPLEMENTO write FEND_COBRA_COMPLEMENTO;

    [Column('END_COBRA_BAIRRO', ftString, 60)]
    [Dictionary('END_COBRA_BAIRRO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_COBRA_BAIRRO: Nullable<string> read FEND_COBRA_BAIRRO write FEND_COBRA_BAIRRO;

    [Column('END_COBRA_CIDADE_IBGE', ftString, 10)]
    [Dictionary('END_COBRA_CIDADE_IBGE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_COBRA_CIDADE_IBGE: Nullable<string> read FEND_COBRA_CIDADE_IBGE write FEND_COBRA_CIDADE_IBGE;

    [Column('END_COBRA_CIDADE', ftString, 60)]
    [Dictionary('END_COBRA_CIDADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property END_COBRA_CIDADE: Nullable<string> read FEND_COBRA_CIDADE write FEND_COBRA_CIDADE;

    [Column('END_COBRA_CEP', ftString, 10)]
    [Dictionary('END_COBRA_CEP', 'Mensagem de validação', '', '', '!99.999-999;0;', taLeftJustify)]
    property END_COBRA_CEP: Nullable<string> read FEND_COBRA_CEP write FEND_COBRA_CEP;

    [Column('ID_TRANSPORTADORA', ftInteger)]
    [Dictionary('ID_TRANSPORTADORA', 'Mensagem de validação', '', '000000', '', taLeftJustify)]
    property ID_TRANSPORTADORA: Nullable<Integer> read FID_TRANSPORTADORA write FID_TRANSPORTADORA;

    [Column('TIPO_FRETE', ftInteger)]
    [Dictionary('TIPO_FRETE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property TIPO_FRETE: Nullable<Integer> read FTIPO_FRETE write FTIPO_FRETE;

    [Column('ID_COBRANCA', ftInteger)]
    [Dictionary('ID_COBRANCA', 'Mensagem de validação', '', '000', '', taLeftJustify)]
    property ID_COBRANCA: Nullable<Integer> read FID_COBRANCA write FID_COBRANCA;

    [Column('COBRANCA_DESCRICAO', ftString, 20)]
    [Dictionary('COBRANCA_DESCRICAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COBRANCA_DESCRICAO: Nullable<string> read FCOBRANCA_DESCRICAO write FCOBRANCA_DESCRICAO;

    [Column('TIPO_COBRANCA', ftInteger)]
    [Dictionary('TIPO_COBRANCA', 'Mensagem de validação', '', '000', '', taLeftJustify)]
    property TIPO_COBRANCA: Nullable<Integer> read FTIPO_COBRANCA write FTIPO_COBRANCA;

    [Column('ID_COND_PGTO', ftInteger)]
    [Dictionary('ID_COND_PGTO', 'Mensagem de validação', '', '000', '', taLeftJustify)]
    property ID_COND_PGTO: Nullable<Integer> read FID_COND_PGTO write FID_COND_PGTO;

    [Column('ID_MERCADO', ftString, 4)]
    [Dictionary('ID_MERCADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_MERCADO: Nullable<string> read FID_MERCADO write FID_MERCADO;

    [Column('MERCADO', ftString, 40)]
    [Dictionary('MERCADO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property MERCADO: Nullable<string> read FMERCADO write FMERCADO;

    [Column('ID_PAIS_GRADE', ftString, 4)]
    [Dictionary('ID_PAIS_GRADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PAIS_GRADE: Nullable<string> read FID_PAIS_GRADE write FID_PAIS_GRADE;

    [Column('PAIS_GRADE', ftString, 40)]
    [Dictionary('PAIS_GRADE', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property PAIS_GRADE: Nullable<string> read FPAIS_GRADE write FPAIS_GRADE;

    [Column('ID_CONTA_CPA', ftString, 7)]
    [Dictionary('ID_CONTA_CPA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_CONTA_CPA: Nullable<string> read FID_CONTA_CPA write FID_CONTA_CPA;

    [Column('CONTA_CPA', ftString, 40)]
    [Dictionary('CONTA_CPA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CONTA_CPA: Nullable<string> read FCONTA_CPA write FCONTA_CPA;

    [Column('ID_NIVEL_FLX', ftString, 3)]
    [Dictionary('ID_NIVEL_FLX', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_NIVEL_FLX: Nullable<string> read FID_NIVEL_FLX write FID_NIVEL_FLX;

    [Column('NIVEL_FLX', ftString, 40)]
    [Dictionary('NIVEL_FLX', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NIVEL_FLX: Nullable<string> read FNIVEL_FLX write FNIVEL_FLX;

    [Column('ID_CONTA_FLX', ftString, 7)]
    [Dictionary('ID_CONTA_FLX', 'Mensagem de validação', '', '', '!9.9.9.99.99;0;', taLeftJustify)]
    property ID_CONTA_FLX: Nullable<string> read FID_CONTA_FLX write FID_CONTA_FLX;

    [Column('CONTA_FLX', ftString, 40)]
    [Dictionary('CONTA_FLX', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property CONTA_FLX: Nullable<string> read FCONTA_FLX write FCONTA_FLX;

    [Association(OneToMany, 'ID', 'PESSOA_CONTATO', 'ID_PESSOA')]
    [CascadeActions([CascadeAutoInc, CascadeInsert, CascadeUpdate, CascadeDelete])]
    property PESSOA_CONTATO: TObjectList<TPESSOA_CONTATO> read FPessoaContato write FPessoaContato;

    [Association(OneToMany, 'ID', 'PESSOA_REP', 'ID_PESSOA')]
    [CascadeActions([CascadeAutoInc, CascadeInsert, CascadeUpdate, CascadeDelete])]
    property PESSOA_REP: TObjectList<TPESSOA_REP> read FPessoaRep write FPessoaRep;
end;

implementation

{ TPESSOA }

constructor TPESSOA.Create;
begin
  FPessoaContato := TObjectList<TPESSOA_CONTATO>.Create;
  FPessoaRep := TObjectList<TPESSOA_REP>.Create;
end;

destructor TPESSOA.Destroy;
begin
  if Assigned(FPessoaContato) then
    FPessoaContato.Free;
  if Assigned(FPessoaRep) then
    FPessoaRep.Free;

  inherited;
end;

initialization
  TRegisterClass.RegisterEntity(TPESSOA)

end.
