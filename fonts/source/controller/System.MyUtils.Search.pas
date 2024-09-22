unit System.MyUtils.Search;

interface

uses
  Search.Types;

type
  iMyUtilsSearch = interface
  ['{7399EAFA-BC3C-49BD-B1E1-55D7B124052C}']
    procedure EmpresaGrupo;
  end;

  TMyUtilsSearch = class(TInterfacedObject, iMyUtilsSearch)
  private
  { Private declarations }
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iMyUtilsSearch;
  { declarations of iMyUtilsSearch }
  protected
  { Protected declarations }
    procedure EmpresaGrupo;
  end;

implementation

uses
  Tools4D.Router;

{ TMyUtilsSearch }

constructor TMyUtilsSearch.Create;
begin

end;

destructor TMyUtilsSearch.Destroy;
begin

  inherited;
end;

procedure TMyUtilsSearch.EmpresaGrupo;
begin
  Browse.GetValue(nil,rtDescription).GetValue;
end;

class function TMyUtilsSearch.New: iMyUtilsSearch;
begin
  Result := Self.Create;
end;

end.
