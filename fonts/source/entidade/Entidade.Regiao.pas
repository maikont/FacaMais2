unit Entidade.Regiao;

interface

uses
  Data.DB,
  dbcbr.mapping.attributes,
  dbcbr.mapping.classes,
  dbcbr.mapping.register,
  dbcbr.types.mapping,
  Entidade.RegiaoMicroregiao,
  Generics.Collections,
  ormbr.types.blob,
  ormbr.types.lazy,
  ormbr.types.nullable,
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
    FREGIAO_MICROREGIAO: TObjectList<TREGIAO_MICROREGIAO>;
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
    [Association(OneToMany,'ID_REGIAO','REGIAO_MICROREGIAO','ID_REGIAO')]
    [CascadeActions([CascadeNone,CascadeInsert, CascadeUpdate, CascadeDelete])]
    property REGIAO_MICROREGIAO: TObjectList<TREGIAO_MICROREGIAO> read FREGIAO_MICROREGIAO write FREGIAO_MICROREGIAO;
  end;

implementation

constructor TREGIAO.Create;
begin
  FREGIAO_MICROREGIAO := TObjectList<TREGIAO_MICROREGIAO>.Create;
end;

destructor TREGIAO.Destroy;
begin
  if Assigned(FREGIAO_MICROREGIAO) then
    FREGIAO_MICROREGIAO.Free;

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TREGIAO)

end.
