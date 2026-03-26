unit App.Browser;

interface

uses
  App.Browser.Tables,
  System.Classes,
  Unitool.Search.Classes,
  Unitool.Search.Interfaces,
  Unitool.Search.Types;

type
  // Esta classe implementa funções de TUBrowser - da unit Unitool.Search.Browser
  iAppBrowser = interface
  ['{7CE6D877-5EE9-414A-ABE9-2A15D598665C}']
    function EmpresaGrupo: Boolean;
  end;

  TAppBrowser = class(TInterfacedObject, iAppBrowser)
  private
  { Private declarations }
    FBrowserTable: iAppBrowserTables;
    FKey: Word;
  public
  { Public declarations }
    constructor Create(AComponentCODE,AComponentDESCRIPTION: TComponent; AKey: Word);
    destructor Destroy; override;
    class function New(AComponentCODE,AComponentDESCRIPTION: TComponent; AKey: Word): iAppBrowser;
  { declarations of iAppBrowser }
    function EmpresaGrupo: Boolean;
  protected
  { Protected declarations }
  end;

implementation

uses
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Search.Browser,
  Unitool.Search.GetValue;

{ TAppBrowser }

constructor TAppBrowser.Create(AComponentCODE,
  AComponentDESCRIPTION: TComponent; AKey: Word);
begin
  FBrowserTable := TAppBrowserTables.New(AComponentCODE,AComponentDESCRIPTION);
  FKey := AKey;
end;

destructor TAppBrowser.Destroy;
begin

  inherited;
end;

function TAppBrowser.EmpresaGrupo: Boolean;
begin
  Result := USearch.Browser(FBrowserTable.EmpresaGrupo,FKey).Browser;
end;

class function TAppBrowser.New(AComponentCODE,
  AComponentDESCRIPTION: TComponent; AKey: Word): iAppBrowser;
begin
  Result := Self.Create(AComponentCODE,AComponentDESCRIPTION,AKey);
end;

end.
