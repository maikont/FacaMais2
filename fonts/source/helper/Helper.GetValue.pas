//    CLASSE HELPER
//      Implementa funções de TUSearchGetValue
//      localizada na unit Unitool.Search.Browser

unit Helper.GetValue;

interface

uses
  Helper.Browser.Classes,
  System.Classes,
  Unitool.Search.Types;

type
  iHGetValue = interface
  ['{B8BFDF76-CE2C-44EA-B8E3-1CA857FF0121}']
    function Cidade: Boolean;
    function EmpresaGrupo: Boolean;
    function Estado: Boolean;
    function Pais: Boolean;
  end;

  THGetValue = class(TInterfacedObject, iHGetValue)
  private
  { Private declarations }
    FHUBrowser: THUBrowser;
    FResultType: TResultType;
  public
  { Public declarations }
    constructor Create(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AResultType: TResultType);
    destructor Destroy; override;
    class function New(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AResultType: TResultType): iHGetValue;
  { declarations of iHGetValue }
    function Cidade: Boolean;
    function EmpresaGrupo: Boolean;
    function Estado: Boolean;
    function Pais: Boolean;
  protected
  { Protected declarations }
  end;

implementation

uses
  Unitool.Base,
  Unitool.Base.Router;

{ THGetValue }

function THGetValue.Cidade: Boolean;
begin
  Result := USearch.GetValue(FHUBrowser.Cidade,FResultType).GetValue;
end;

constructor THGetValue.Create(AComponent_CODE,
  AComponent_DESCRIPTION: TComponent; AResultType: TResultType);
begin
  FHUBrowser := THUBrowser.Create(AComponent_CODE,AComponent_DESCRIPTION);
  FResultType := AResultType;
end;

destructor THGetValue.Destroy;
begin
  FreeObject(FHUBrowser);
  inherited;
end;

function THGetValue.EmpresaGrupo: Boolean;
begin
  Result := USearch.GetValue(FHUBrowser.EmpresaGrupo,FResultType).GetValue;
end;

function THGetValue.Estado: Boolean;
begin
  Result := USearch.GetValue(FHUBrowser.Estado,FResultType).GetValue;
end;

class function THGetValue.New(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AResultType: TResultType): iHGetValue;
begin
  Result := Self.Create(AComponent_CODE,AComponent_DESCRIPTION,AResultType);
end;

function THGetValue.Pais: Boolean;
begin
  Result := USearch.GetValue(FHUBrowser.Pais,FResultType).GetValue;
end;

end.
