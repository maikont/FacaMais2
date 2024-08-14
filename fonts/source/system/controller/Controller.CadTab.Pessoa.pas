unit Controller.CadTab.Pessoa;

interface

uses
  // OrmBr
  ormbr.container.dataset.interfaces,
  //
  CadastroCNPJ.Classes.Dados,
  Controller.CadTab.Functions,
  Data.DB,
  DelphiTools.Types,
  Entidade.Pessoa;

type
  iCadTabPessoa = interface
  ['{7D358A3A-4CE3-46B3-88FB-E31C63A93601}']
    function ApplyUpdates(ATable:IContainerDataSet<TPESSOA>;AActionState:TActionState): Boolean;
    function CanSave(ADataSet:TDataSet;AActionState:TActionState): Boolean;

    function EnquadramentoGetText(const ASender: TField) : string;
    function EnquadramentoSetText(const AText: string) : string;
    function RelacionamentoGetText(const ASender: TField) : string;
    function RelacionamentoSetText(const AText: string) : string;
    function TipoCobrancaGetText(const ASender: TField) : string;
    function TipoCobrancaSetText(const AText: string) : string;
    function TipoFreteGetText(const ASender: TField) : string;
    function TipoFreteSetText(const AText: string) : string;
    function TipoPessoaGetText(const ASender: TField) : string;
    function TipoPessoaSetText(const AText: string) : string;
    procedure ConsultarCNPJ(ADataSet : TDataSet);
    procedure ConsultaEstadoPais(ADataSet : TDataSet);
    procedure DefaultValue(ADataSet : TDataSet);
    procedure SetRelacionamento(ADataSet : TDataSet);
  end;

  TCadTabPessoa = class(TInterfacedObject, iCadTabPessoa)
  private
  { Private declarations }
    FCadTabFuncionats: iCadTabFunctions;
    procedure DadosCNPJPessoa(ADataSet:TDataSet; ADadosCNPJ:TCNPJDados);
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iCadTabPessoa;
  { declarations of iCadTabPessoa }
    function ApplyUpdates(ATable:IContainerDataSet<TPESSOA>;AActionState:TActionState): Boolean;
    function CanSave(ADataSet:TDataSet;AActionState:TActionState): Boolean;

    function EnquadramentoGetText(const ASender: TField) : string;
    function EnquadramentoSetText(const AText: string) : string;
    function RelacionamentoGetText(const ASender: TField) : string;
    function RelacionamentoSetText(const AText: string) : string;
    function TipoCobrancaGetText(const ASender: TField) : string;
    function TipoCobrancaSetText(const AText: string) : string;
    function TipoFreteGetText(const ASender: TField) : string;
    function TipoFreteSetText(const AText: string) : string;
    function TipoPessoaGetText(const ASender: TField) : string;
    function TipoPessoaSetText(const AText: string) : string;
    procedure ConsultarCNPJ(ADataSet : TDataSet);
    procedure ConsultaEstadoPais(ADataSet : TDataSet);
    procedure DefaultValue(ADataSet : TDataSet);
    procedure SetRelacionamento(ADataSet : TDataSet);
  protected
  { Protected declarations }
  end;

implementation

uses
  CadastroCNPJ,
  Controller.Tables,
  dbConexao.Factory.DataSet,
  DelphiTools,
  Model.Connection,
  System.MyUtils,
  System.StrUtils,
  System.SysUtils;

{ TCadTabPessoa }

function TCadTabPessoa.ApplyUpdates(ATable:IContainerDataSet<TPESSOA>;AActionState:TActionState): Boolean;
var
  LSequence:Integer;
begin
  Result := False;
  LSequence := ATable.Current.ID;
  try
    if AActionState = asEdit then
    begin
      ATable.DataSet.FieldByName('DATA_ALTERACAO').AsDateTime := Now();
    end;
    ATable.Post;
    ATable.ApplyUpdates(0);
    Result := True;
    if AActionState = asInsert then
      TTableSequence.New.PessoaId.AlterSequence(LSequence);
  except
    on e:Exception do
      MyMessage.Exception(e.Message,e.ClassName);
  end;
end;

function TCadTabPessoa.CanSave(ADataSet: TDataSet;
  AActionState: TActionState): Boolean;
begin
  Result := TCadTabFunctions.New.CanSave(ADataSet,AActionState);
end;

procedure TCadTabPessoa.ConsultaEstadoPais(ADataSet: TDataSet);
var
  LQuery  : TDataSet;
  LCmdSQL : string;
begin
  if (not ToolDB.InEditModes(ADataSet)) or (not ADataSet.FieldByName('ID_CIDADE').AsInteger > 1) then
    Exit;
  LQuery    := TDataSet(TdbConexaoFactoryDataSet.New.DataSet.Query(modelConnection.FConnQuery));
  try
    LCmdSQL   := Concat('   SELECT e.ID_ESTADO ESTADO_ID,',                sLineBreak,
                        '          e.SIGLA     ESTADO_SIGLA,',             sLineBreak,
                        '          e.NOME      ESTADO_NOME,',              sLineBreak,
                        '          p.ID_PAIS   PAIS_ID,',                  sLineBreak,
                        '          p.SIGLA     PAIS_SIGLA,',               sLineBreak,
                        '          P.NOME      PAIS_NOME',                 sLineBreak,
                        '     FROM CIDADE c',                              sLineBreak,
                        'LEFT JOIN ESTADO e ON e.ID_ESTADO = c.ID_ESTADO', sLineBreak,
                        'LEFT JOIN PAIS   p ON p.ID_PAIS   = c.ID_PAIS',   sLineBreak,
                        '    WHERE c.ID_CIDADE = ', ADataSet.FieldByName('ID_CIDADE').AsString);
    if not ToolDB.DataSet(LQuery).Open(LCmdSQL) then
      Exit;
    ADataSet.FieldByName('ID_ESTADO').AsInteger   := LQuery.FieldByName('ESTADO_ID').AsInteger;
    ADataSet.FieldByName('ESTADO_SIGLA').AsString := LQuery.FieldByName('ESTADO_SIGLA').AsString;
    ADataSet.FieldByName('ESTADO').AsString       := LQuery.FieldByName('ESTADO_NOME').AsString;
    ADataSet.FieldByName('ID_PAIS').AsInteger     := LQuery.FieldByName('PAIS_ID').AsInteger;
    ADataSet.FieldByName('PAIS_SIGLA').AsString   := LQuery.FieldByName('PAIS_SIGLA').AsString;
    ADataSet.FieldByName('PAIS').AsString         := LQuery.FieldByName('PAIS_NOME').AsString;
  finally
    if Assigned(LQuery) then
      LQuery.Free;
  end;
end;

procedure TCadTabPessoa.ConsultarCNPJ(ADataSet: TDataSet);
var
  LDadosCNPJ: TCNPJDados;
begin
  ADataSet.DisableControls;
  try
    if ToolDB.InEditModes(ADataSet) then
    begin
      MyMessage.Error('Consultar CNPJ','O componente DataSet não está em modo de edição.');
      Exit;
    end;
    LDadosCNPJ := TCadastroCNPJ.New(ADataSet.FieldByName('CNPJ_CPF').AsString).CNPJws.CNPJDados;
    if not Assigned(LDadosCNPJ) then
    begin
      MyMessage.Show('Consultar CNPJ',mtAtencao,
        Concat('A pesquisa não retornou nenhum dado.',sLineBreak,
        'Verifique os dados informados e se o problema persistir, contate o responsável pelo sistema.'));
      Exit;
    end;
  finally
    ADataSet.EnableControls;
  end;
end;

constructor TCadTabPessoa.Create;
begin
  FCadTabFuncionats := TCadTabFunctions.New;
  FCadTabFuncionats.SetTableName('PESSOA');
  FCadTabFuncionats.SetFieldId('ID_PESSOA');
  FCadTabFuncionats.SetFieldName('NOME');
end;

procedure TCadTabPessoa.DadosCNPJPessoa(ADataSet:TDataSet; ADadosCNPJ:TCNPJDados);
begin
  if (not Assigned(ADataSet)) or (not ToolDB.InEditModes(ADataSet)) or (not Assigned(ADadosCNPJ)) then
  begin
    MyMessage.Error('Dados CNPJ Pessoa','Os componentes não estão instanciados, ou não estão em mode de edição');
    Exit;
  end;

end;

procedure TCadTabPessoa.DefaultValue(ADataSet: TDataSet);
begin

end;

destructor TCadTabPessoa.Destroy;
begin

  inherited;
end;

function TCadTabPessoa.EnquadramentoGetText(const ASender: TField): string;
begin

end;

function TCadTabPessoa.EnquadramentoSetText(const AText: string): string;
begin

end;

class function TCadTabPessoa.New: iCadTabPessoa;
begin
  Result := Self.Create;
end;

function TCadTabPessoa.RelacionamentoGetText(const ASender: TField): string;
begin

end;

function TCadTabPessoa.RelacionamentoSetText(const AText: string): string;
begin

end;

procedure TCadTabPessoa.SetRelacionamento(ADataSet: TDataSet);
begin

end;

function TCadTabPessoa.TipoCobrancaGetText(const ASender: TField): string;
begin

end;

function TCadTabPessoa.TipoCobrancaSetText(const AText: string): string;
begin

end;

function TCadTabPessoa.TipoFreteGetText(const ASender: TField): string;
begin

end;

function TCadTabPessoa.TipoFreteSetText(const AText: string): string;
begin

end;

function TCadTabPessoa.TipoPessoaGetText(const ASender: TField): string;
begin

end;

function TCadTabPessoa.TipoPessoaSetText(const AText: string): string;
begin

end;

end.
