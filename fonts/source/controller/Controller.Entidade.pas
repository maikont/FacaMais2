unit Controller.Entidade;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Model.Entidade.Interfaces,
  System.StrUtils,
  Tools4D.Types;

type
  TControllerEntidade = class(TInterfacedObject, iControllerEntidade)
  private
  { Private declarations }
    FModelEntidade: iModelEntidade;
    function CanApplyUpdates(AAutoGenerateID: Boolean=False): Boolean;
    function ExistsId(AQuery: TDataSet; AAutoGenerateID: Boolean=False): Boolean;
    function ExistsName(AQuery: TDataSet): Boolean;
  public
  { Public declarations }
    constructor Create(AModelEntidade: iModelEntidade);
    destructor Destroy; override;
    class function New(AModelEntidade: iModelEntidade) : iControllerEntidade;
  { declarations of iControllerEntidade }
    function Append: Boolean;
    function ApplyUpdates(AValueID: string; AAutoGenerateID: Boolean=False): Boolean;
    function Cancel: Boolean;
    function Close: Boolean;
    function Delete: Boolean;
    function Edit: Boolean;
    function Open(AValue: string = ''): Boolean;
    function OpenWhere(const AWhere: string; const AOrderBy: string = ''): Boolean;
  protected
  { Protected declarations }
  end;

implementation

uses
  Model.Connection,
  System.MyUtils,
  System.SysUtils,
  Tools4D,
  Tools4D.Router;

{ TControllerEntidade }

function TControllerEntidade.Append: Boolean;
var
  i: Integer;
begin
  Result := False;
  try
    //verifica se existe uma transacao ativa com a tabela;
    if Database.InEditModes(FModelEntidade.DataSet) then
    begin
      MyMessage.Show('Incluir',Concat('Já existe uma operação de inclusão ou edição em andamento.',sLineBreak,
        'Antes de prosseguir, cancele a operação atual.'),mtAtencao);
      Exit;
    end;
    //prepara o dataset para inclusão de novo registro;
    FModelEntidade.Append;
    //verifica se existe campos com valores padrão a serem preenchidos;
    for i := 0 to Pred(FModelEntidade.DataSet.FieldList.Count) do
    begin
      if (FModelEntidade.DataSet.FieldList.Fields[i].FieldName <> 'InternalField') and
         (FModelEntidade.DataSet.FieldList.Fields[i].DefaultExpression <> '')
      then
          FModelEntidade.DataSet.FieldList.Fields[i].AsString := FModelEntidade.DataSet.FieldList.Fields[i].DefaultExpression;
    end;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'Append');
  end;
end;

function TControllerEntidade.ApplyUpdates(AValueID: string; AAutoGenerateID: Boolean=False): Boolean;
begin
  Result := False;
  FModelEntidade.SetValueId(AValueId);
  if CanApplyUpdates then
  begin
    ReplaceCharacters(FModelEntidade.DataSet);
    Result := FModelEntidade.ApplyUpdates;
    Database.RefreshConnection(modelConnection.FConnMain);
  end;
end;

function TControllerEntidade.CanApplyUpdates(AAutoGenerateID: Boolean=False): Boolean;
var
  LQuery: TDataSet;
begin
  Result := False;
  LQuery := Conexao.Factory.DataSet.Query(modelConnection.FConnQuery).AsDataSet;
  try
    //Verifica se os campos obrigatórios estão preenchidos.
    //  se não estiverem sai do método;
    if not Database.RequiredFields(FModelEntidade.DataSet) then
      Exit;
    //verifica se já existe um registro com o mesmo ID na tabela;
    //  se existir, interrompe a operação.
    //  a função retorna false se existe e true se não existe;
    if ExistsId(LQuery) then
    begin
      if AAutoGenerateID then
        repeat
          //testar codigos até que encontre um disponivel

        until (not ExistsId(LQuery))
      else
        Exit;
    end;
    //verifica se já existe um registro com o mesmo nome na tabala;
    //  se existir, questiona o usuário se deseja continuar com a inclusão.
    //  a função retorna false se o usuário optar por não ApplyUpdates o registro
    //  com um nome que já existe na tabela e true se optar por ApplyUpdates;
    if ExistsName(LQuery) then
      Exit;
    //define o resultado da função como true e a inclusão será feita;
    Result := True;
  finally
    if Assigned(LQuery) then
      LQuery.Free;
  end;
end;

function TControllerEntidade.Cancel: Boolean;
begin
  Result := False;
  try
    FModelEntidade.Cancel;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'Cancel');
  end;
end;

function TControllerEntidade.Close: Boolean;
begin
  Result := False;
  try
    FModelEntidade.Close;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'Close');
  end;
end;

constructor TControllerEntidade.Create(AModelEntidade: iModelEntidade);
begin
  FModelEntidade := AModelEntidade;
end;

function TControllerEntidade.Delete: Boolean;
begin
  Result := MyMessage.Delete;
  try
    if Result then
      FModelEntidade.Delete;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'Delete');
  end;
end;

destructor TControllerEntidade.Destroy;
begin

  inherited;
end;

function TControllerEntidade.Edit: Boolean;
begin
  Result := False;
  try
    FModelEntidade.Edit;
    Result := True;
  except
    on e:Exception do
      MyMessage.Exception(e,Self.UnitName,'Edit');
  end;
end;

function TControllerEntidade.ExistsId(AQuery: TDataSet; AAutoGenerateID: Boolean=False): Boolean;
begin
  Result := True;
  var LFieldId: string        := FModelEntidade.Field_ID;
  var LTableName: string      := FModelEntidade.Table_Name;
  var LValueId: string        := FModelEntidade.DataSet.FieldByName(LFieldId).AsString;
  var LFieldType: TFieldType  := FModelEntidade.DataSet.FieldByName(LFieldId).DataType;

  if (LTableName = '') and (LFieldId = '') then
  begin
    MyMessage.Error('[Salvar] Existe código','Não foi possível obter o nome da tabela e do campo.');
    Exit;
  end;

  var LCmdSQL: string := Concat('SELECT COUNT(',LFieldId,') ',LFieldId,
                                ' FROM ',LTableName,
                                ' WHERE ',LFieldId,' = ',IfThen(LFieldType in _StringField,LValueId.QuotedString,LValueId));
  Result := Database.DataSet(AQuery).Open(LCmdSQL,LFieldId,'0');

  if (Result) and (not AAutoGenerateID) then
  begin
    LTableName := TextoModoTitulo(LTableName, True);
    MyMessage.Error('[Salvar] Existe código',Concat('O código ',LValueId,' já existe na tabela ',
      LTableName,sLineBreak,'Defina outro código e tente novamente.'));
  end;
end;

function TControllerEntidade.ExistsName(AQuery: TDataSet): Boolean;
begin
  Result := True;
  var LFieldName: string      := FModelEntidade.Field_Name;
  var LTableName: string      := FModelEntidade.Table_Name;
  var LValueName: string      := FModelEntidade.DataSet.FieldByName(LFieldName).AsString;
  var LFieldType: TFieldType  := FModelEntidade.DataSet.FieldByName(LFieldName).DataType;

  if (LTableName = '') and (LFieldName = '') then
  begin
    MyMessage.Error('[Salvar] Existe nome','Não foi possível objeter o nome da tabela e do campo.');
    Exit;
  end;

  var LCmdSQL: string := Concat('SELECT COUNT(',LFieldName,') ',LFieldName,
                                ' FROM ',LTableName,
                                ' WHERE ',LFieldName,' = ',IfThen(LFieldType in _StringField,LValueName.QuotedString,LValueName));
  Result := Database.DataSet(AQuery).Open(LCmdSQL,LFieldName,'0');

  if Result then
  begin
    LTableName := TextoModoTitulo(LTableName,True);
    Result := MyMessage.Dialog('[Salvar] Existe nome',Concat('O nome ',LValueName,' já existe na tabela ',
                LTableName,sLineBreak,'Deseja incluir o registro mesmo assim?.'),dfYes,mdYesNo);
  end;
end;

class function TControllerEntidade.New(AModelEntidade: iModelEntidade) : iControllerEntidade;
begin
  Result := Self.Create(AModelEntidade);
end;

function TControllerEntidade.Open(AValue: string = ''): Boolean;
begin
  Result := False;
  if AValue = '' then
  begin
    MyMessage.Atencao('Pesquisar',Concat('Nenhum valor informado.',sLineBreak,
      'Defina um valor e tente novamente.'));
    Exit;
  end;
  FModelEntidade.Open(AValue);
  Result := (FModelEntidade.DataSet.RecordCount > 0);
end;

function TControllerEntidade.OpenWhere(const AWhere: string; const AOrderBy: string = ''): Boolean;
begin
  Result := False;
  if AWhere = '' then
  begin
    MyMessage.Error('Pesquisar',Concat('Os parâmetros de pesquisa não foram definidos.',sLineBreak,
      'Verifique os parâmetros de filtros e tente novamente.'));
    Exit;
  end;
  FModelEntidade.OpenWhere(AWhere,AOrderBy);
  Result := (FModelEntidade.DataSet.RecordCount > 0);
end;

end.
