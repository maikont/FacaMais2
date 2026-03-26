unit Entidade.CadEmpresaGrupo;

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
  [Table('CAD_EMPRESA_GRUPO', '')]
  [PrimaryKey('ID_EMPRESA_GRUPO',NotInc, NoSort, False, 'Chave primária')]
  TCAD_EMPRESA_GRUPO = class
  private
    { Private declarations }
    FID_EMPRESA_GRUPO: Integer;
    FINATIVO: string;
    FNOME: string;
  public
    { Public declarations }
    constructor Create;
    destructor Destroy; override;
    [Restrictions([NotNull])]
    [Column('ID_EMPRESA_GRUPO', ftInteger)]
    [Dictionary('ID_EMPRESA_GRUPO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property ID_EMPRESA_GRUPO: Integer read FID_EMPRESA_GRUPO write FID_EMPRESA_GRUPO;

    [Column('INATIVO', ftString, 1)]
    [Dictionary('INATIVO', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property INATIVO: string read FINATIVO write FINATIVO;

    [Column('NOME', ftString, 60)]
    [Dictionary('NOME', 'Mensagem de validação', '', '', '', taLeftJustify)]
    property NOME: string read FNOME write FNOME;
  end;

implementation

constructor TCAD_EMPRESA_GRUPO.Create;
begin

end;

destructor TCAD_EMPRESA_GRUPO.Destroy;
begin

  inherited
end;

initialization
  TRegisterClass.RegisterEntity(TCAD_EMPRESA_GRUPO)

end.
