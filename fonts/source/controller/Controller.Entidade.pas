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
    function CanApplyUpdates(AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
    function ExistsId(AQuery: TDataSet; AAutoGenerateID: Boolean=False): Boolean;
    function ExistsName(AQuery: TDataSet): Boolean;
  public
  { Public declarations }
    constructor Create(AModelEntidade: iModelEntidade);
    destructor Destroy; override;
    class function New(AModelEntidade: iModelEntidade) : iControllerEntidade;
  { declarations of iControllerEntidade }
    function Append: Boolean;
    function ApplyUpdates(AValue_ID: string; AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
    function Cancel: Boolean;
    function Close: Boolean;
    function Column_DisplayFormat(AColumnName: string): string;
    function Column_ID: string;
    function Column_MaskEdit(AColumnName: string): string;
    function Column_NAME: string;
    function Delete: Boolean;
    function Edit: Boolean;
    function Field_ID: TField;
    function Field_NAME: TField;
    function Gen_ID: string;
    function Next_ID: string;
    function Open(AValue: string = ''): Boolean;
    function OpenWhere(const AWhere: string; const AOrderBy: string = ''): Boolean;
    function Table_NAME: string;
  protected
  { Protected declarations }
  end;

implementation

uses
  Model.Connection,
  System.MyUtils,
  System.SysUtils,
  Tools4D,
  Tools4D.Router, Controller.Mapping.Entity;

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

function TControllerEntidade.ApplyUpdates(AValue_ID: string; AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
begin
  Result := False;
  FModelEntidade.SetValueId(Column_ID, AValue_ID);
  if CanApplyUpdates(AActionState,AAutoGenerateID) then
  begin
    ReplaceCharacters(FModelEntidade.DataSet);
    Result := FModelEntidade.ApplyUpdates;
    Database.RefreshConnection(modelConnection.FConnMain);
  end;
end;

function TControllerEntidade.CanApplyUpdates(AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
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

function TControllerEntidade.Column_DisplayFormat(AColumnName: string): string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).DisplayFormat(AColumnName);
end;

function TControllerEntidade.Column_ID: string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).Column_ID;
end;

function TControllerEntidade.Column_MaskEdit(AColumnName: string): string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).MaskEdit(AColumnName);
end;

function TControllerEntidade.Column_NAME: string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).Column_NAME;
end;

constructor TControllerEntidade.Create(AModelEntidade: iModelEntidade);
begin
  FModelEntidade := AModelEntidade;
end;

function TControllerEntidade.Delete: Boolean;
begin
  Result := False;
  try
    if MyMessage.Delete then
    begin
      FModelEntidade.Delete;
      FModelEntidade.ApplyUpdates;
      Database.RefreshConnection(modelConnection.FConnMain);
      Result := True;
    end;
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
  var LColumn_ID: string      := Column_ID;
  var LTable_NAME: string     := Table_Name;
  var LValueId: string        := FModelEntidade.DataSet.FieldByName(LColumn_ID).AsString;
  var LFieldType: TFieldType  := FModelEntidade.DataSet.FieldByName(LColumn_ID).DataType;

  if FModelEntidade.DataSet.State in [dsEdit] then
  begin
    Result := False;
    Exit;
  end;

  if (LTable_NAME = '') and (LColumn_ID = '') then
  begin
    MyMessage.Error('[Salvar] Existe código','Não foi possível obter o nome da tabela e do campo.');
    Exit;
  end;
  var LCmdSQL: string := Concat('SELECT COUNT(',LColumn_ID,') ',LColumn_ID,
                                ' FROM ',LTable_NAME,
                                ' WHERE ',LColumn_ID,' = ',IfThen(LFieldType in _StringField,LValueId.QuotedString,LValueId));
  Result := Database.DataSet(AQuery).Open(LCmdSQL,LColumn_ID,'0');

  if (Result) and (not AAutoGenerateID) then
  begin
    LTable_NAME := TextoModoTitulo(LTable_NAME, True);
    MyMessage.Error('[Salvar] Existe código',Concat('O código ',LValueId,' já existe na tabela ',
      LTable_NAME,sLineBreak,'Defina outro código e tente novamente.'));
  end;
end;

function TControllerEntidade.ExistsName(AQuery: TDataSet): Boolean;
begin
  Result := True;
  var LColumn_NAME: string    := Column_NAME;
  var LTable_NAME: string     := Table_Name;
  var LValueName: string      := FModelEntidade.DataSet.FieldByName(LColumn_NAME).AsString;
  var LFieldType: TFieldType  := FModelEntidade.DataSet.FieldByName(LColumn_NAME).DataType;

  if (LTable_NAME = '') and (LColumn_NAME = '') then
  begin
    MyMessage.Error('[Salvar] Existe nome','Não foi possível objeter o nome da tabela e do campo.');
    Exit;
  end;

  var LCmdSQL: string := Concat('SELECT COUNT(',LColumn_NAME,') ',LColumn_NAME,
                                ' FROM ',LTable_NAME,
                                ' WHERE ',LColumn_NAME,' = ',IfThen(LFieldType in _StringField,LValueName.QuotedString,LValueName));
  Result := Database.DataSet(AQuery).Open(LCmdSQL,LColumn_NAME,'0');

  if Result then
  begin
    LTable_NAME := TextoModoTitulo(LTable_NAME,True);
    Result := MyMessage.Dialog('[Salvar] Existe nome',Concat('O nome ',LValueName,' já existe na tabela ',
                LTable_NAME,sLineBreak,'Deseja incluir o registro mesmo assim?.'),dfYes,mdYesNo);
  end;
end;

function TControllerEntidade.Field_ID: TField;
begin
  Result := FModelEntidade.DataSet.FindField(Column_ID);
end;

function TControllerEntidade.Field_NAME: TField;
begin
  Result := FModelEntidade.DataSet.FindField(Column_NAME);
end;

function TControllerEntidade.Gen_ID: string;
var
  LQuery: TDataSet;
begin
  LQuery := FactoryQuery;
  Result := Database.DataSet(LQuery)
    .Select({Select}'RDB$GENERATOR_NAME',
              {From}'RDB$GENERATORS',
             {Where}'RDB$SYSTEM_FLAG = 0 '+
                'AND RDB$GENERATOR_NAME = ' +QuotedStr('GEN_' +Table_NAME +'_ID'));
  LQuery.Free;
end;

class function TControllerEntidade.New(AModelEntidade: iModelEntidade) : iControllerEntidade;
begin
  Result := Self.Create(AModelEntidade);
end;

function TControllerEntidade.Next_ID: string;
var
  LGen_ID: string;
  LQuery: TDataSet;
begin
  LGen_ID := Gen_ID;
  if LGen_ID = '' then
  begin
    Result := '';
    Exit;
  end;
  LQuery := FactoryQuery;
  if Database.DataSet(LQuery).Open('SELECT GEN_ID(' +LGen_ID +',0)+1 GEN_ID FROM RDB$DATABASE') then
    Result := LQuery.FieldByName('GEN_ID').AsString;
  LQuery.Free;
end;

function TControllerEntidade.Open(AValue: string = ''): Boolean;
begin
  Result := False;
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

function TControllerEntidade.Table_NAME: string;
begin
  Result := TMappingEntity.New(FModelEntidade.EntityClass).Table_NAME;
end;

end.
