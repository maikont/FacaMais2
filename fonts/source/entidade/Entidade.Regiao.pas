unit Entidade.Regiao;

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
  // Relations
  Entidade.RegiaoMicrorregiao,
  //
  Data.DB,
  Generics.Collections,
  System.Classes,
  System.SysUtils;

type
  [Entity]
  [Table('REGIAO', '')]
  [PrimaryKey('ID_REGIAO',NotInc, NoSort, False, 'Chave primária')]
  [OrderBy('ID_REGIAO')]
  TREGIAO = class
  private
    { Private declarations }
    FID_REGIAO: Integer;
    FNOME: string;

    //Relation Tables
    FREGIAO_MICRORREGIAO: TObjectList<TREGIAO_MICRORREGIAO>;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_REGIAO', ftInteger)]
    [Dictionary('ID_REGIAO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_REGIAO: Integer read FID_REGIAO write FID_REGIAO;

    [Column('NOME', ftString, 100)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: string read FNOME write FNOME;

    //Relation Tables
    [Association(OneToMany,'ID_REGIAO','REGIAO_MICRORREGIAO','ID_REGIAO')]
    [CascadeActions([CascadeNone,CascadeInsert, CascadeUpdate, CascadeDelete])]
    property REGIAO_MICRORREGIAO: TObjectList<TREGIAO_MICRORREGIAO> read FREGIAO_MICRORREGIAO write FREGIAO_MICRORREGIAO;
  end;

implementation

constructor TREGIAO.Create;
begin
  FREGIAO_MICRORREGIAO := TObjectList<TREGIAO_MICRORREGIAO>.Create;

end;

destructor TREGIAO.Destroy;
begin
  if Assigned(FREGIAO_MICRORREGIAO) then
    FREGIAO_MICRORREGIAO.Free;

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TREGIAO)

end.
