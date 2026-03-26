unit Entidade.PessoaRep;

interface

uses
  Data.DB,
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes,
  dbcbr.mapping.register,
  dbcbr.types.mapping,
  Entidade.PessoaRepComissao,
  Generics.Collections,
  ormbr.types.blob,
  ormbr.types.lazy,
  ormbr.types.nullable,
  System.Classes,
  System.SysUtils;

type
  [Entity]
  [Table('PESSOA_REP', '')]
  [PrimaryKey('ID', NotInc, NoSort, False, 'Chave primária')]
  TPESSOA_REP = class
  private
    { Private declarations }
    FID: Integer;
    FID_PESSOA: Integer;
    FNOME: Nullable<String>;
    FUSA_NOME_CAD_PESSOA: Nullable<String>;
    FCOMISSAO: Nullable<Double>;
    FPESSOA_REP_COMISSAO: TObjectList<TPESSOA_REP_COMISSAO>;
    FRECEBE_DANFE: Nullable<String>;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID', ftInteger)]
    [Dictionary('ID', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID: Integer read FID write FID;

    [Restrictions([NotNull])]
    [Column('ID_PESSOA', ftInteger)]
    [Dictionary('ID_PESSOA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_PESSOA: Integer read FID_PESSOA write FID_PESSOA;

    [Column('NOME', ftString, 40)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: Nullable<String> read FNOME write FNOME;

    [Column('USA_NOME_CAD_PESSOA', ftString, 1)]
    [Dictionary('USA_NOME_CAD_PESSOA', 'Mensagem de validação', 'N', '', '', taLeftJustify)]
    property USA_NOME_CAD_PESSOA: Nullable<String> read FUSA_NOME_CAD_PESSOA write FUSA_NOME_CAD_PESSOA;

    [Column('RECEBE_DANFE', ftString, 1)]
    [Dictionary('RECEBE_DANFE', 'Mensagem de validação', 'N', '', '', taLeftJustify)]
    property RECEBE_DANFE: Nullable<String> read FRECEBE_DANFE write FRECEBE_DANFE;

    [Column('COMISSAO', ftFloat)]
    [Dictionary('COMISSAO', 'Mensagem de validação', '0', '#,##0.00', '', taRightJustify)]
    property COMISSAO: Nullable<Double> read FCOMISSAO write FCOMISSAO;

    [Association(OneToMany, 'ID', 'PESSOA_REP_COM', 'ID_PESSOA')]
    [CascadeActions([CascadeAutoInc, CascadeInsert, CascadeUpdate, CascadeDelete])]
    property PESSOA_REP_COM: TObjectList<TPESSOA_REP_COMISSAO> read FPESSOA_REP_COMISSAO write FPESSOA_REP_COMISSAO;
  end;

implementation

{ TPESSOA_REP }

constructor TPESSOA_REP.Create;
begin
  FPESSOA_REP_COMISSAO := TObjectList<TPESSOA_REP_COMISSAO>.Create;
end;

destructor TPESSOA_REP.Destroy;
begin
  if Assigned(FPESSOA_REP_COMISSAO) then
    FPESSOA_REP_COMISSAO.Free;

  inherited;
end;

initialization
  TRegisterClass.RegisterEntity(TPESSOA_REP)

end.
