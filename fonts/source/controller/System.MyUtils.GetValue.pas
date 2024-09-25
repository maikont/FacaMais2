unit System.MyUtils.GetValue;

interface

uses
  Search.Classes,
  Search.Types, System.MyUtils.BrowseClass, System.Classes;

type
  iMyUtilsGetValue = interface
  ['{7399EAFA-BC3C-49BD-B1E1-55D7B124052C}']
    function EmpresaGrupo: Boolean;
  end;

  TMyUtilsGetValue = class(TInterfacedObject, iMyUtilsGetValue)
  private
  { Private declarations }
    FSBrowse: TSBrowse;
    FBrowse: iBorwseClass;
  public
  { Public declarations }
    constructor Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
    destructor Destroy; override;
    class function New(AComponent_CODE, AComponent_DESCRIPTION: TComponent): iMyUtilsGetValue;
  { declarations of iMyUtilsGetValue }
  protected
  { Protected declarations }
    function EmpresaGrupo: Boolean;
  end;

implementation

uses
  Tools4D.Router;

{ TMyUtilsGetValue }

constructor TMyUtilsGetValue.Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
begin
  FBrowse := TBrowseClass.New(AComponent_CODE,AComponent_DESCRIPTION);
end;

destructor TMyUtilsGetValue.Destroy;
begin
  if Assigned(FSBrowse) then
    FSBrowse.Free;

  inherited;
end;

function TMyUtilsGetValue.EmpresaGrupo: Boolean;
begin
  Result := Browse.GetValue(FBrowse.EmpresaGrupo,rtDescription).GetValue;
end;

class function TMyUtilsGetValue.New(AComponent_CODE, AComponent_DESCRIPTION: TComponent): iMyUtilsGetValue;
begin
  Result := Self.Create(AComponent_CODE,AComponent_DESCRIPTION);
end;

end.
