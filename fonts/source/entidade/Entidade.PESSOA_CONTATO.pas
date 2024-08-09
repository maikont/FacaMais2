unit Entidade.PESSOA_CONTATO;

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
  [Table('PESSOA_CONTATO', '')]
  [PrimaryKey('ID', NotInc, NoSort, False, 'Chave primária')]
  TGLink_PESSOA_CONTATO = class
  private
    { Private declarations } 
    FID: Integer;
    FID_PESSOA: Integer;
    FNOME: Nullable<String>;
    FEMAIL: Nullable<String>;
    FTELEFONE: Nullable<String>;
    FRAMAL: Nullable<String>;
    FCELULAR: Nullable<String>;
    FRECEBE_NF: Nullable<String>;
    FRECEBE_OC: Nullable<String>;
    FRECEBE_PEDIDO: Nullable<String>;
    FRECEBE_COBRANCA: Nullable<String>;
  public
    { Public declarations }
    [Restrictions([NotNull])]
    [Column('ID', ftInteger)]
    [Dictionary('ID', 'Mensagem de validação', '', '', '', taCenter)]
    property ID: Integer read FID write FID;

    [Restrictions([NotNull])]
    [Column('ID_PESSOA', ftInteger)]
    [Dictionary('ID_PESSOA', 'Mensagem de validação', '', '', '', taCenter)]
    property ID_PESSOA: Integer read FID_PESSOA write FID_PESSOA;

    [Column('NOME', ftString, 40)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;

    [Column('EMAIL', ftString, 100)]
    [Dictionary('EMAIL', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property EMAIL: Nullable<String> read FEMAIL write FEMAIL;

    [Column('TELEFONE', ftString, 14)]
    [Dictionary('TELEFONE', 'Mensagem de validação', '', '', '!(99) 9999-9999;0;_', taLeftJustify)]
    property TELEFONE: Nullable<String> read FTELEFONE write FTELEFONE;

    [Column('RAMAL', ftString, 5)]
    [Dictionary('RAMAL', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property RAMAL: Nullable<String> read FRAMAL write FRAMAL;

    [Column('CELULAR', ftString, 14)]
    [Dictionary('CELULAR', 'Mensagem de validação', '', '', '!(99) 9.9999-9999;0;_', taLeftJustify)]
    property CELULAR: Nullable<String> read FCELULAR write FCELULAR;

    [Column('RECEBE_NF', ftString, 1)]
    [Dictionary('RECEBE_NF', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property RECEBE_NF: Nullable<String> read FRECEBE_NF write FRECEBE_NF;

    [Column('RECEBE_OC', ftString, 1)]
    [Dictionary('RECEBE_OC', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property RECEBE_OC: Nullable<String> read FRECEBE_OC write FRECEBE_OC;

    [Column('RECEBE_PEDIDO', ftString, 1)]
    [Dictionary('RECEBE_PEDIDO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property RECEBE_PEDIDO: Nullable<String> read FRECEBE_PEDIDO write FRECEBE_PEDIDO;

    [Column('RECEBE_COBRANCA', ftString, 1)]
    [Dictionary('RECEBE_COBRANCA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property RECEBE_COBRANCA: Nullable<String> read FRECEBE_COBRANCA write FRECEBE_COBRANCA;
  end;

implementation

initialization
  TRegisterClass.RegisterEntity(TGLink_PESSOA_CONTATO)

end.
