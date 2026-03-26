unit APPdb.Generator;

interface

uses
  APPdb.DataSet,
  Data.DB,
  DelphiTools,
  System.SysUtils,
  System.Classes, DelphiTools.Message.Types;

type
  iAPPdbGenerator = interface
  ['{5A254EF5-3558-46AC-8EEF-8C496A795AF7}']
    function Increment(AValue : Integer = 0) : iAPPdbGenerator;
    function Last : Integer;
    function Next : Integer;
    procedure AlterSequence(AValue : Integer);
    {<summary> Tables Generators </summary>}
    function EmpresaID : iAPPdbGenerator;
    function MargemCalculoID : iAPPdbGenerator;
    function OrcamentoID : iAPPdbGenerator;
    function OrcamentoItemID : iAPPdbGenerator;
    function PessoaID : iAPPdbGenerator;
    function ProcessoID : iAPPdbGenerator;
    function ProdutoID : iAPPdbGenerator;
    function ProdutoFacID : iAPPdbGenerator;
    function ProdutoFacTamID : iAPPdbGenerator;
    function ProdutoPrecoID : iAPPdbGenerator;
    function ProdutoProcessoID : iAPPdbGenerator;
    function ProdutoMatPrimaID : iAPPdbGenerator;
    function ProdutoViraID : iAPPdbGenerator;
    function TributacaoID : iAPPdbGenerator;
  end;

  TAPPdbGenerator = class(TInterfacedObject, iAPPdbGenerator)
  private
  { Private declarations }
    FConnection : TComponent;
    FGenerator : string;
    FIncrementValue : Integer;
    function GeneratorValue(AIncrement : Integer = 0) : Integer;
  public
  { Public declarations }
    constructor Create(AConnection : TComponent);
    destructor Destroy; override;
    class function New(AConnection : TComponent) : iAPPdbGenerator;
  { declarations of iAPPdbGenerator }
    function Increment(AValue : Integer = 0) : iAPPdbGenerator;
    function Last : Integer;
    function Next : Integer;
    procedure AlterSequence(AValue : Integer);
    {<summary> Tables Generators </summary>}
    function EmpresaID : iAPPdbGenerator;
    function MargemCalculoID : iAPPdbGenerator;
    function OrcamentoID : iAPPdbGenerator;
    function OrcamentoItemID : iAPPdbGenerator;
    function PessoaID : iAPPdbGenerator;
    function ProcessoID : iAPPdbGenerator;
    function ProdutoID : iAPPdbGenerator;
    function ProdutoFacID : iAPPdbGenerator;
    function ProdutoFacTamID : iAPPdbGenerator;
    function ProdutoPrecoID : iAPPdbGenerator;
    function ProdutoProcessoID : iAPPdbGenerator;
    function ProdutoMatPrimaID : iAPPdbGenerator;
    function ProdutoViraID : iAPPdbGenerator;
    function TributacaoID : iAPPdbGenerator;
  protected
  { Protected declarations }
  end;

implementation

{ TAPPdbGenerator }

constructor TAPPdbGenerator.Create(AConnection : TComponent);
begin
  FConnection := AConnection;
  FIncrementValue := 1;
end;

destructor TAPPdbGenerator.Destroy;
begin

  inherited;
end;

function TAPPdbGenerator.EmpresaID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_EMPRESA_ID';
end;

function TAPPdbGenerator.GeneratorValue(AIncrement : Integer = 0) : Integer;
var
  LCmdSQL : string;
  LDataSet : TDataSet;
begin
  Result := -1;
  LDataSet := TDataSet(TAPPdbDataset.New.DataSet.Query(FConnection));
  try
    if (FGenerator = '') or (AIncrement < 0) then
    begin
      ToolMessage.Error('Erro!','O sequenciador ou valor de incremento não foram definidos.');
      Abort;
    end;
    LCmdSQL := Concat('SELECT GEN_ID(',FGenerator,', ',AIncrement.ToString,') FROM RDB$DATABASE');
    if APPdb.DataSet(LDataSet).Open(LCmdSQL) then
      Result := LDataSet.FieldByName('GEN_ID').AsInteger;
  finally
    LDataSet.Free;
  end;
end;

function TAPPdbGenerator.Increment(AValue : Integer = 0) : iAPPdbGenerator;
begin
  Result := Self;
  FIncrementValue := AValue;
end;

function TAPPdbGenerator.Last: Integer;
begin
  Result := GeneratorValue;
end;

function TAPPdbGenerator.MargemCalculoID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_MARGEM_CALCULO_ID';
end;

class function TAPPdbGenerator.New(AConnection : TComponent) : iAPPdbGenerator;
begin
  Result := Self.Create(AConnection);
end;

function TAPPdbGenerator.Next: Integer;
begin
  Result := GeneratorValue(1);
end;

function TAPPdbGenerator.OrcamentoID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_ORCAMENTO_ID';
end;

function TAPPdbGenerator.OrcamentoItemID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_ORCAMENTO_ITEM_ID';
end;

function TAPPdbGenerator.PessoaID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PESSOA_ID';
end;

function TAPPdbGenerator.ProcessoID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PROCESSO_ID';
end;

function TAPPdbGenerator.ProdutoFacID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PRODUTO_FAC_ID';
end;

function TAPPdbGenerator.ProdutoFacTamID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PRODUTO_FAC_TAM_ID';
end;

function TAPPdbGenerator.ProdutoID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PRODUTO_ID';
end;

function TAPPdbGenerator.ProdutoMatPrimaID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PRODUTO_MATPRIMA_ID';
end;

function TAPPdbGenerator.ProdutoPrecoID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PRODUTO_PRECO_ID';
end;

function TAPPdbGenerator.ProdutoProcessoID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PRODUTO_PROCESSO_ID';
end;

function TAPPdbGenerator.ProdutoViraID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_PRODUTO_VIRA_ID';
end;

function TAPPdbGenerator.TributacaoID: iAPPdbGenerator;
begin
  Result := Self;
  FGenerator := 'GEN_TRIBUTACAO_ID';
end;

procedure TAPPdbGenerator.AlterSequence(AValue : Integer);
var
  LCmdSQL : string;
  LMessage : string;
begin
  if (FGenerator = '') and (AValue < 0) then
  begin
    APPMessage.Show('O sequenciador ou valor não foram definidos.'+sLineBreak+
                    'Se o problema persistir, contate o desenvolvedor do sistema!','Alterar Sequenciador',mtErro);
    Abort;
  end;
  LMessage := '';
  LCmdSQL := Concat('ALTER SEQUENCE ',FGenerator,' RESTART WITH ',AValue.ToString);
  if not APPData.Connection(datamodulePrincipal.connPesquisa).ExecSQL(LCmdSQL,LMessage) then
    if LMessage <> '' then
    begin
      APPMessage.Show(Concat('Não foi possível alterar o sequenciador: ',FGenerator,sLineBreak,
                             'Se o probelma persistir, contate o administrador do sistema!'),
                             'Alterar Sequenciador',mtErro);
    end;
end;

end.
