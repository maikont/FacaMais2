unit Controller.Tables;

interface

uses
  dbConexao.Generator;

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
    FdbGenerator: TdbConexaoGenerator;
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
  FdbGenerator.AlterSequence(AValue);
end;

constructor TTableSequence.Create;
begin
  FdbGenerator := TdbConexaoGenerator.Create(modelConnection.FConnMain,FSequenceName);
end;

destructor TTableSequence.Destroy;
begin
  if Assigned(FdbGenerator) then
    FdbGenerator.Free;
  inherited;
end;

function TTableSequence.Increment(AValue: Integer): iTableSequence;
begin
  Result := Self;
  FdbGenerator.Increment(AValue);
end;

function TTableSequence.Last: Integer;
begin
  Result := FdbGenerator.Last;
end;

class function TTableSequence.New: iTableSequence;
begin
  Result := Self.Create;
end;

function TTableSequence.Next: Integer;
begin
  Result := FdbGenerator.Next;
end;

function TTableSequence.PessoaId: iTableSequence;
begin
  Result := Self;
  FSequenceName := 'GEN_PESSOA_ID';
end;

end.
