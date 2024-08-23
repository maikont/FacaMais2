unit Controller.Entidade.Pessoa;

interface

type
  iControllerEntidade = interface
  ['{B2819B50-C958-4E5A-A397-A87DBC7028A7}']
  end;

  TControllerEntidadePessoa = class(TInterfacedObject, iControllerEntidade)
  private
  { Private declarations }
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iControllerEntidade;
  { declarations of iControllerEntidade }
  protected
  { Protected declarations }
  end;

implementation

{ TControllerEntidadePessoa }

constructor TControllerEntidadePessoa.Create;
begin

end;

destructor TControllerEntidadePessoa.Destroy;
begin

  inherited;
end;

class function TControllerEntidadePessoa.New: iControllerEntidade;
begin
  Result := Self.Create;
end;

end.
