unit Controller.Entidade;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Model.Entidade.Interfaces,
  System.StrUtils,
  Unitool.Base.Types;

type
  TControllerEntidade = class(TInterfacedObject, iControllerEntidade)
  private
  { Private declarations }
    FModelEntidade: iModelEntidade;
    function CanApplyUpdates(AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
    function ExistsId(AQuery: TDataSet; AAutoGenerateID: Boolean=False): Boolean;
    function ExistsName(AQuery: TDataSet): Boolean;
  public
  { Public declarations }
    constructor Create(AModelEntidade: iModelEntidade);
    class function New(AModelEntidade: iModelEntidade) : iControllerEntidade;
  { declarations of iControllerEntidade }
    function Append: Boolean;
    function ApplyUpdates(AValueID: string; AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
    function Cancel: Boolean;
    function Close: Boolean;
    function ColumnDisplayFormat(AColumnName: string): string;
    function ColumnID: string;
    function ColumnMaskEdit(AColumnName: string): string;
    function ColumnNAME: string;
    function Delete: Boolean;
    function Edit: Boolean;
    function FieldID: TField;
    function FieldNAME: TField;
    function GenID: string;
    function NextID: string;
    function Open(AValue: string = ''): Boolean;
    function OpenWhere(const AWhere: string; const AOrderBy: string = ''): Boolean;
    function TableNAME: string;
  protected
  { Protected declarations }
  end;

implementation

uses
  App.Manager,
  Controller.Mapping.Entity,
  Model.Connection,
  System.SysUtils,
  Unitool.Base,
  Unitool.Base.Constants,
  Unitool.Base.Router;

{ TControllerEntidade }

function TControllerEntidade.Append: Boolean;
var
  i: Integer;
begin
  Result := False;
  try
    //verifica se existe uma transacao ativa com a tabela;
    if UNodusDB.Manager.DataSet(FModelEntidade.DataSet).InEditModes then
    begin
      Manager.NewMessage.Warning('Incluir',
        'Já existe uma operação de inclusão ou edição em andamento.' +sLineBreak +
        'Antes de prosseguir, cancele a operação atual.');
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
      Manager.NewMessage.Exception(e,Self.UnitName,'Append');
  end;
end;

function TControllerEntidade.ApplyUpdates(AValueID: string; AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
begin
  Result := False;
  if not UNodusDB.Manager.DataSet(FModelEntidade.DataSet).InEditModes then
  begin
    Manager.NewMessage.Warning(Self.UnitName,'ApplyUpdates','O componente DataSet não está em modo de edição.');
  end;

  FModelEntidade.SetValueId(ColumnID, AValueID);
  if CanApplyUpdates(AActionState,AAutoGenerateID) then
  begin
    ReplaceCharacters(FModelEntidade.DataSet);
    Result := FModelEntidade.ApplyUpdates;
    UNodusDB.Manager.Connection(modelConnection.FConnMain).RefreshConnection;
  end;
end;

function TControllerEntidade.CanApplyUpdates(AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
var
  LQuery: TDataSet;
begin
  Result := False;
  LQuery := Manager.CreateQuery;
  try
    //Verifica se os campos obrigatórios estão preenchidos.
    //  se não estiverem sai do método;
    if not UNodusDB.Manager.DataSet(FModelEntidade.DataSet).RequiredFieldsInformed then
      Exit;
    //Se a ação for igual a asEdit permite a operação.
    if AActionState = asEdit then
    begin
      Result := True;
      Exit;
    end;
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
      Manager.NewMessage.Exception(e,Self.UnitName,'Cancel');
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
      Manager.NewMessage.Exception(e,Self.UnitName,'Close');
  end;
end;

function TControllerEntidade.ColumnDisplayFormat(AColumnName: string): string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).DisplayFormat(AColumnName);
end;

function TControllerEntidade.ColumnID: string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).ColumnID;
end;

function TControllerEntidade.ColumnMaskEdit(AColumnName: string): string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).MaskEdit(AColumnName);
end;

function TControllerEntidade.ColumnNAME: string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).ColumnNAME;
end;

constructor TControllerEntidade.Create(AModelEntidade: iModelEntidade);
begin
  FModelEntidade := AModelEntidade;
end;

function TControllerEntidade.Delete: Boolean;
begin
  Result := False;
  try
    if Manager.NewMessage.Dialog.Delete then
    begin
      FModelEntidade.Delete;
      FModelEntidade.ApplyUpdates;
      UNodusDB.Manager.Connection(modelConnection.FConnMain).RefreshConnection;
      Result := True;
    end;
  except
    on e:Exception do
      Manager.NewMessage.Exception(e,Self.UnitName,'Delete');
  end;
end;

function TControllerEntidade.Edit: Boolean;
begin
  Result := False;
  try
    FModelEntidade.Edit;
    Result := True;
  except
    on e:Exception do
      Manager.NewMessage.Exception(e,Self.UnitName,'Edit');
  end;
end;

function TControllerEntidade.ExistsId(AQuery: TDataSet; AAutoGenerateID: Boolean=False): Boolean;
var
  LCmdSQL, LColumnID, LTableNAME, LValueID: string;
  LFieldType: TFieldType;
begin
  Result := True;
  LColumnID := ColumnID;
  LTableNAME := TableName;
  LValueID := FModelEntidade.DataSet.FieldByName(LColumnID).AsString;
  LFieldType := FModelEntidade.DataSet.FieldByName(LColumnID).DataType;

  if (LTableNAME = '') and (LColumnID = '') then
  begin
    Manager.NewMessage.Error('[Salvar]: Existe código','Não foi possível obter o nome da tabela e do campo.');
    Exit;
  end;

  LCmdSQL := 'SELECT COUNT(' +  LColumnID +') ' +LColumnID +' FROM ' +LTableNAME +
             ' WHERE ' +LColumnID +' = ' +IfThen(LFieldType in _StringField,QuotedStr(LValueID),LValueID);
  Result := UNodusDB.Manager.DataSet(AQuery).Open(LCmdSQL,LColumnID,'0');

  if (Result) and (not AAutoGenerateID) then
  begin
    LTableNAME := TextoModoTitulo(LTableNAME, True);
    Manager.NewMessage.Error('[Salvar]: Existe código',
      'O código ' +LValueID +' já existe na tabela ' +
      LTableNAME +sLineBreak +'Defina outro código e tente novamente.');
  end;
end;

function TControllerEntidade.ExistsName(AQuery: TDataSet): Boolean;
var
  LCmdSQL, LColumnNAME, LTableNAME, LValueNAME: string;
  LFieldType: TFieldType;
begin
  Result := True;
  LColumnNAME := ColumnNAME;
  LTableNAME := TableName;
  LValueNAME := FModelEntidade.DataSet.FieldByName(LColumnNAME).AsString;
  LFieldType := FModelEntidade.DataSet.FieldByName(LColumnNAME).DataType;

  if (LTableNAME = '') and (LColumnNAME = '') then
  begin
    Manager.NewMessage.Error('Salvar','Não foi possível obter o nome da tabela e do campo.');
    Exit;
  end;

  LCmdSQL := 'SELECT COUNT(' +  LColumnNAME +') ' +LColumnNAME +' FROM ' +LTableNAME +
             ' WHERE ' +LColumnNAME +' = ' +IfThen(LFieldType in _StringField,QuotedStr(LValueNAME),LValueNAME);
  Result := UNodusDB.Manager.DataSet(AQuery).Open(LCmdSQL,LColumnNAME,'0');

  if (Result) then
  begin
    LTableNAME := TextoModoTitulo(LTableNAME, True);
    Manager.NewMessage.Dialog('Salvar',
      'O nome ' +LValueNAME +' já existe na tabela ' +LTableNAME +sLineBreak +
      'Deseja salvar o registro mesmo assim?.',dfNo,mdYesNo,mtyConfirmation);
  end;
end;

function TControllerEntidade.FieldID: TField;
begin
  Result := FModelEntidade.DataSet.FindField(ColumnID);
end;

function TControllerEntidade.FieldNAME: TField;
begin
  Result := FModelEntidade.DataSet.FindField(ColumnNAME);
end;

function TControllerEntidade.GenID: string;
begin
  Result := Manager.Select('RDB$GENERATORS','RDB$GENERATOR_NAME',
    'RDB$SYSTEM_FLAG=0 AND RDB$GENERATOR_NAME=' +QuotedStr('GEN_' +TableName +'_ID'));
end;

class function TControllerEntidade.New(AModelEntidade: iModelEntidade) : iControllerEntidade;
begin
  Result := Self.Create(AModelEntidade);
end;

function TControllerEntidade.NextID: string;
var
  LGen_ID: string;
  LQuery: TDataSet;
begin
  Result := '';
  LGen_ID := GenID;
  if LGen_ID = '' then
    Exit;
  LQuery := Manager.CreateQuery;
  if UNodusDB.Manager.DataSet(LQuery).Open('SELECT GEN_ID(' +LGen_ID +',0)+1 GEN_ID FROM RDB$DATABASE') then
    Result := LQuery.FieldByName('GEN_ID').AsString;
  LQuery.Free;
end;

function TControllerEntidade.Open(AValue: string=''): Boolean;
begin
  Result := False;
  try
    FModelEntidade.Open(AValue);
    Result := (FModelEntidade.DataSet.RecordCount > 0);
  except
    on e:Exception do
      Manager.NewMessage.Exception(e,Self.UnitName,'Open');
  end;
end;

function TControllerEntidade.OpenWhere(const AWhere: string; const AOrderBy: string = ''): Boolean;
begin
  Result := False;
  if AWhere = '' then
  begin
    Manager.NewMessage.Error('Pesquisar','Os parâmetros de pesquisa não foram definidos.' +sLineBreak +
      'Verifique os valores dos filtros de pesquisa e tente novamente.');
    Exit;
  end;
  FModelEntidade.OpenWhere(AWhere,AOrderBy);
  Result := (FModelEntidade.DataSet.RecordCount > 0);
end;

function TControllerEntidade.TableName: string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).TableName;
end;

end.
