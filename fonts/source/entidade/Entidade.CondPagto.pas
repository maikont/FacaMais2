unit Entidade.CondPagto;

interface

uses
  // Relations
  Entidade.CondPagtoDia,
  // EndRelations
  Data.DB,
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes,
  dbcbr.mapping.register,
  dbcbr.types.mapping,
  Generics.Collections,
  ormbr.types.blob,
  ormbr.types.lazy,
  ormbr.types.nullable,
  System.Classes,
  System.SysUtils;

type
  [Entity]
  [Table('COND_PAGTO', '')]
  [PrimaryKey('ID_COND_PAGTO',NotInc, NoSort, False, 'Chave primária')]
  TCOND_PAGTO = class
  private
    { Private declarations }
    FID_COND_PAGTO: Integer;
    FNOME: string;
    FCOMPRA: string;
    FVENDA: string;

    //Relation Tables
    FCOND_PAGTO_DIA: TObjectList<TCOND_PAGTO_DIA>;
    //EndRelation
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_COND_PAGTO', ftInteger)]
    [Dictionary('ID_COND_PAGTO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_COND_PAGTO: Integer read FID_COND_PAGTO write FID_COND_PAGTO;

    [Column('NOME', ftString, 60)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: string read FNOME write FNOME;

    [Column('COMPRA', ftString, 1)]
    [Dictionary('COMPRA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property COMPRA: string read FCOMPRA write FCOMPRA;

    [Column('VENDA', ftString, 1)]
    [Dictionary('VENDA', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property VENDA: string read FVENDA write FVENDA;

    //Relation Tables
    [Association(OneToMany,'ID_COND_PAGTO','COND_PAGTO_DIA','ID_COND_PAGTO')]
    [CascadeActions([CascadeNone,CascadeInsert, CascadeUpdate, CascadeDelete])]
    property COND_PAGTO_DIA: TObjectList<TCOND_PAGTO_DIA> read FCOND_PAGTO_DIA write FCOND_PAGTO_DIA;
    //EndRelation
  end;

implementation

constructor TCOND_PAGTO.Create;
begin
  FCOND_PAGTO_DIA := TObjectList<TCOND_PAGTO_DIA>.Create;

end;

destructor TCOND_PAGTO.Destroy;
begin
  if Assigned(FCOND_PAGTO_DIA) then
    FCOND_PAGTO_DIA.Free;

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TCOND_PAGTO)

end.
