//    CLASSE HELPER
//      Implementa funções de TUBrowser
//      localizada na unit Unitool.Search.Browser

unit Helper.Browser;

interface

uses
  Helper.Browser.Classes,
  System.Classes,
  Unitool.Search.Classes,
  Unitool.Search.Interfaces,
  Unitool.Search.Types;

type
  iHBrowser = interface
  ['{7CE6D877-5EE9-414A-ABE9-2A15D598665C}']
    function EmpresaGrupo: Boolean;
  end;

  THBrowser = class(TInterfacedObject, iHBrowser)
  private
  { Private declarations }
    FHUBrowser: THUBrowser;
    FKey: Word;
  public
  { Public declarations }
    constructor Create(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AKey: Word);
    destructor Destroy; override;
    class function New(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AKey: Word): iHBrowser;
  { declarations of iHBrowser }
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

{ THBrowser }

constructor THBrowser.Create(AComponent_CODE,
  AComponent_DESCRIPTION: TComponent; AKey: Word);
begin
  FHUBrowser := THUBrowser.Create(AComponent_CODE,AComponent_DESCRIPTION);
  FKey := AKey;
end;

destructor THBrowser.Destroy;
begin
  FreeObject(FHUBrowser);

  inherited;
end;

function THBrowser.EmpresaGrupo: Boolean;
begin
  Result := USearch.Browser(FHUBrowser.EmpresaGrupo,FKey).Browser;
end;

class function THBrowser.New(AComponent_CODE,
  AComponent_DESCRIPTION: TComponent; AKey: Word): iHBrowser;
begin
  Result := Self.Create(AComponent_CODE,AComponent_DESCRIPTION,AKey);
end;

end.
