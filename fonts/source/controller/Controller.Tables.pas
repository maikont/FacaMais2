unit Controller.Tables;

interface

uses
  Unitool.NodusDB.Generator;

type
  iTableSequence = interface
  ['{EAD07223-6CA3-47A8-9EA3-D1082B870E9F}']
    function Increment(AValue:Integer = 0): iTableSequence;
    function Last: Integer;
    function Next: Integer;
    procedure AlterSequence(AValue:Integer);
  { Tables }
    function PessoaId: iTableSequence;
  end;

  TTableSequence = class(TInterfacedObject, iTableSequence)
  private
  { Private declarations }
    FGenerator: TUNodusDBGenerator;
  public
  { Public declarations }
    FSequenceName: string;
    constructor Create;
    destructor Destroy; override;
    class function New : iTableSequence;
  { declarations of iTableSequence }
    function Increment(AValue:Integer = 0): iTableSequence;
    function Last: Integer;
    function Next: Integer;
    procedure AlterSequence(AValue:Integer);
  { Tables }
    function PessoaId: iTableSequence;
  protected
  { Protected declarations }
  end;

implementation

uses
  Model.Connection;

{ TTableSequence }

procedure TTableSequence.AlterSequence(AValue: Integer);
begin
  FGenerator.AlterSequence(AValue);
end;

constructor TTableSequence.Create;
begin
  FGenerator := TUNodusDBGenerator.Create(modelConnection.FConnMain,FSequenceName);
end;

destructor TTableSequence.Destroy;
begin
  if Assigned(FGenerator) then
    FGenerator.Free;
  inherited;
end;

function TTableSequence.Increment(AValue: Integer): iTableSequence;
begin
  Result := Self;
  FGenerator.Increment(AValue);
end;

function TTableSequence.Last: Integer;
begin
  Result := FGenerator.Last;
end;

class function TTableSequence.New: iTableSequence;
begin
  Result := Self.Create;
end;

function TTableSequence.Next: Integer;
begin
  Result := FGenerator.Next;
end;

function TTableSequence.PessoaId: iTableSequence;
begin
  Result := Self;
  FSequenceName := 'GEN_PESSOA_ID';
end;

end.
