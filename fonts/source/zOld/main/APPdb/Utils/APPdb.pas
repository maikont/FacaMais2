unit APPdb;

interface

uses
  APPdb.Generator;

type
  iAPPdb = interface
  ['{4186724A-74CB-4223-AE0B-6439FE90DB8B}']
    function Generator : iAPPdbGenerator;
  end;

  TAPPdb = class(TInterfacedObject, iAPPdb)
  private
  { Private declarations }
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iAPPdb;
  { declarations of iAPPdb }
    function Generator : iAPPdbGenerator;
  protected
  { Protected declarations }
  end;

implementation

{ TAPPdb }

constructor TAPPdb.Create;
begin

end;

destructor TAPPdb.Destroy;
begin

  inherited;
end;

function TAPPdb.Generator: iAPPdbGenerator;
begin
  Result := TAPPdbGenerator.New;
end;

class function TAPPdb.New: iAPPdb;
begin
  Result := Self.Create;
end;

end.
