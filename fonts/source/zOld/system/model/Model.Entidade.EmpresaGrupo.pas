unit Model.Entidade.EmpresaGrupo;

interface

type
  iInterface = interface

  end;

  TClass = class(TInterfacedObject, iInterface)
  private
  { Private declarations }
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iInterface;
  { declarations of iInterface }
  protected
  { Protected declarations }
  end;

implementation

{ TClass }

constructor TClass.Create;
begin

end;

destructor TClass.Destroy;
begin

  inherited;
end;

class function TClass.New: iInterface;
begin
  Result := Self.Create;
end;

end.
