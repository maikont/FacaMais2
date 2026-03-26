unit Controller.Cad.Manager;

interface

uses
  Controller.Interfaces,
  Controller.Cad.Comum,
  Model.Entidade.Interfaces;

type
  iControllerCadManager = interface
  ['{B69CD3FA-B34F-46D5-8E99-83829C92EC3C}']
  end;

  TControllerCadManager = class(TInterfacedObject, iControllerCadManager)
  private
  { Private declarations }
  { properties }
    FCadastro: iControllerCad;
    FComum: iControllerCadComum;
    FEntidade: iControllerEntidade;
    FModel: iModelEntidade;
  public
  { Public declarations }
    class function New: iControllerCadManager;
  { declarations of iControllerCadManager }
  { properties }
    property Cadastro: iControllerCad read FCadastro write FCadastro;
    property Comum: iControllerCadComum read FComum write FComum;
    property Entidade: iControllerEntidade read FEntidade write FEntidade;
    property Model: iModelEntidade read FModel write FModel;
  protected
  { Protected declarations }
  end;

implementation

{ TControllerCadManager }

class function TControllerCadManager.New: iControllerCadManager;
begin
  Result := Self.Create;
end;

end.
