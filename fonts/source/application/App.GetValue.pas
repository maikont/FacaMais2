unit App.GetValue;

interface

uses
  App.Browser.Tables,
  System.Classes,
  Unitool.Search.Types;

type
    // Esta classe implementa funções de TUSearchGetValue - da unit  Unitool.Search.Browser
  iAppGetValue = interface
  ['{B8BFDF76-CE2C-44EA-B8E3-1CA857FF0121}']
    function Cidade: Boolean;
    function EmpresaGrupo: Boolean;
    function Estado: Boolean;
    function Pais: Boolean;
  end;

  TAppGetValue = class(TInterfacedObject, iAppGetValue)
  private
  { Private declarations }
    FBrowser: iAppBrowserTables;
    FResultType: TResultType;
  public
  { Public declarations }
    constructor Create(AComponentCODE,AComponentDESCRIPTION: TComponent; AResultType: TResultType);
    class function New(AComponentCODE,AComponentDESCRIPTION: TComponent; AResultType: TResultType): iAppGetValue;
  { declarations of iAppGetValue }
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
  Unitool.Base.Router,
  System.SysUtils;

{ TAppGetValue }

function TAppGetValue.Cidade: Boolean;
begin
  Result := USearch.GetValue(FBrowser.Cidade,FResultType).GetValue;
end;

constructor TAppGetValue.Create(AComponentCODE,
  AComponentDESCRIPTION: TComponent; AResultType: TResultType);
begin
  FBrowser := TAppBrowserTables.New(AComponentCODE,AComponentDESCRIPTION);
  FResultType := AResultType;
end;

function TAppGetValue.EmpresaGrupo: Boolean;
begin
  Result := USearch.GetValue(FBrowser.EmpresaGrupo,FResultType).GetValue;
end;

function TAppGetValue.Estado: Boolean;
begin
  Result := USearch.GetValue(FBrowser.Estado,FResultType).GetValue;
end;

class function TAppGetValue.New(AComponentCODE,AComponentDESCRIPTION: TComponent; AResultType: TResultType): iAppGetValue;
begin
  Result := Self.Create(AComponentCODE,AComponentDESCRIPTION,AResultType);
end;

function TAppGetValue.Pais: Boolean;
begin
  Result := USearch.GetValue(FBrowser.Pais,FResultType).GetValue;
end;

end.
