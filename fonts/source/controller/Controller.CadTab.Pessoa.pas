unit Controller.CadTab.Pessoa;

interface

uses
  Controller.CadTab.Functions, ormbr.container.dataset.interfaces,
  Entidade.Pessoa, DelphiTools.Types;

type
  iCadTabPessoa = interface
  ['{7D358A3A-4CE3-46B3-88FB-E31C63A93601}']
    function ApplyUpdates(ATable:IContainerDataSet<TPESSOA>;AActionState:TActionState): Boolean;
  end;

  TCadTabPessoa = class(TInterfacedObject, iCadTabPessoa)
  private
  { Private declarations }
    FCadTabFuncionats: iCadTabFunctions;
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iCadTabPessoa;
  { declarations of iCadTabPessoa }
    function ApplyUpdates(ATable:IContainerDataSet<TPESSOA>;AActionState:TActionState): Boolean;
  protected
  { Protected declarations }
  end;

implementation

uses
  System.SysUtils;

{ TCadTabPessoa }

function TCadTabPessoa.ApplyUpdates(ATable:IContainerDataSet<TPESSOA>;AActionState:TActionState): Boolean;
var
  LSequence:Integer;
begin
  Result := False;
  LSequence := ATable.Current.ID;
  try
    if AActionState = asEdit then
    begin
      ATable.DataSet.FieldByName('DATA_ALTERACAO').AsDateTime := Now();
    end;
    ATable.Post;
    ATable.ApplyUpdates(0);
    Result := True;
    if AActionState = asInsert then

  finally

  end;
end;

constructor TCadTabPessoa.Create;
begin
  FCadTabFuncionats := TCadTabFunctions.New;
  FCadTabFuncionats.SetTableName('PESSOA');
  FCadTabFuncionats.SetFieldId('ID_PESSOA');
  FCadTabFuncionats.SetFieldName('NOME');
end;

destructor TCadTabPessoa.Destroy;
begin

  inherited;
end;

class function TCadTabPessoa.New: iCadTabPessoa;
begin
  Result := Self.Create;
end;

end.
