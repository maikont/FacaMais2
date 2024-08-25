unit Controller.Entidade;

interface

uses
  Model.Entidade.Interfaces;

type
  iControllerEntidade = interface
  ['{41D70D00-2806-4838-8C1F-787984E75735}']
    function ModelEntidade(AModelEntidade: iModelEntidade): iControllerEntidade;
  end;

  TControllerEntidade = class(TInterfacedObject, iControllerEntidade)
  private
  { Private declarations }
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iControllerEntidade;
  { declarations of iControllerEntidade }
    function ModelEntidade(AModelEntidade: iModelEntidade): iControllerEntidade;
  protected
  { Protected declarations }
  end;

implementation

{ TControllerEntidade }

constructor TControllerEntidade.Create;
begin

end;

destructor TControllerEntidade.Destroy;
begin

  inherited;
end;

function TControllerEntidade.ModelEntidade(
  AModelEntidade: iModelEntidade): iControllerEntidade;
begin

end;

class function TControllerEntidade.New: iControllerEntidade;
begin
  Result := Self.Create;
end;

end.
