unit System.MyUtils.Browse;

interface

uses
  Search.Classes,
  Search.Types,
  System.Classes,
  System.MyUtils.BrowseClass;

type
  iMyBrowseDialog = interface
  ['{7399EAFA-BC3C-49BD-B1E1-55D7B124052C}']
    function EmpresaGrupo: Boolean;
  end;

  TMyBrowseDialog = class(TInterfacedObject, iMyBrowseDialog)
  private
  { Private declarations }
    FBrowse: TBrowseClass;
    FKey: Word;
  public
  { Public declarations }
    constructor Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent; AKey: Word);
    destructor Destroy; override;
    class function New(AComponent_CODE, AComponent_DESCRIPTION: TComponent; AKey: Word): iMyBrowseDialog;
  { declarations of iMyBrowseDialog }
  protected
  { Protected declarations }
    function EmpresaGrupo: Boolean;
  end;

  iMyBrowseGetValue = interface
  ['{7399EAFA-BC3C-49BD-B1E1-55D7B124052C}']
    function Cidade: Boolean;
    function EmpresaGrupo: Boolean;
    function Estado: Boolean;
    function Pais: Boolean;
  end;

  TMyBrowseGetValue = class(TInterfacedObject, iMyBrowseGetValue)
  private
  { Private declarations }
    FBrowse: TBrowseClass;
  public
  { Public declarations }
    constructor Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
    destructor Destroy; override;
    class function New(AComponent_CODE, AComponent_DESCRIPTION: TComponent): iMyBrowseGetValue;
  { declarations of iMyBrowseGetValue }
  protected
  { Protected declarations }
    function Cidade: Boolean;
    function EmpresaGrupo: Boolean;
    function Estado: Boolean;
    function Pais: Boolean;
  end;

implementation

uses
  Tools4D,
  Tools4D.Router;

{ TMyBrowseGetValue }

function TMyBrowseGetValue.Cidade: Boolean;
begin
  Result := Browse.GetValue(FBrowse.Cidade,rtDescription).GetValue;
end;

constructor TMyBrowseGetValue.Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent);
begin
  FBrowse := TBrowseClass.Create(AComponent_CODE,AComponent_DESCRIPTION);
end;

destructor TMyBrowseGetValue.Destroy;
begin
  FreeObject(FBrowse);

  inherited;
end;

function TMyBrowseGetValue.EmpresaGrupo: Boolean;
begin
  Result := Browse.GetValue(FBrowse.EmpresaGrupo,rtDescription).GetValue;
end;

function TMyBrowseGetValue.Estado: Boolean;
begin
  Result := Browse.GetValue(FBrowse.Estado,rtDescription).GetValue;
end;

class function TMyBrowseGetValue.New(AComponent_CODE, AComponent_DESCRIPTION: TComponent): iMyBrowseGetValue;
begin
  Result := Self.Create(AComponent_CODE,AComponent_DESCRIPTION);
end;

function TMyBrowseGetValue.Pais: Boolean;
begin
Result := Browse.GetValue(FBrowse.Pais,rtDescription).GetValue;
end;

{ TMyBrowseDialog }

constructor TMyBrowseDialog.Create(AComponent_CODE, AComponent_DESCRIPTION: TComponent; AKey: Word);
begin
  FBrowse := TBrowseClass.Create(AComponent_CODE,AComponent_DESCRIPTION);
  FKey := AKey;
end;

destructor TMyBrowseDialog.Destroy;
begin
  if Assigned(FBrowse) then
    FBrowse.Free;

  inherited;
end;

function TMyBrowseDialog.EmpresaGrupo: Boolean;
begin
  Result := Browse.Browser(FBrowse.EmpresaGrupo,FKey).Browser;
end;

class function TMyBrowseDialog.New(AComponent_CODE, AComponent_DESCRIPTION: TComponent; AKey: Word): iMyBrowseDialog;
begin
  Result := Self.Create(AComponent_CODE,AComponent_DESCRIPTION, AKey);
end;

end.
