unit Controller.Entidade;

interface

uses
  Model.Entidade.Interfaces, Data.DB, System.StrUtils;

type
  iControllerEntidade = interface
  ['{41D70D00-2806-4838-8C1F-787984E75735}']
    procedure Append;
    procedure ApplyUpdates(MaxErros: Integer = 0);
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Open(AValue: string = '');
    procedure OpenWhere(const AWhere: string; const AOrderBy: string = '');
  end;

  TControllerEntidade = class(TInterfacedObject, iControllerEntidade)
  private
  { Private declarations }
    FModelEntidade: iModelEntidade;

    function CanApplyUpdates: Boolean;
    function ExistsId(AQuery: TDataSet): Boolean;
    function ExistsName(AQuery: TDataSet): Boolean;
  public
  { Public declarations }
    constructor Create(AModelEntidade: iModelEntidade);
    destructor Destroy; override;
    class function New(AModelEntidade: iModelEntidade) : iControllerEntidade;
  { declarations of iControllerEntidade }
    procedure Append;
    procedure ApplyUpdates(MaxErros: Integer = 0);
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Open(AValue: string = '');
    procedure OpenWhere(const AWhere: string; const AOrderBy: string = '');
  protected
  { Protected declarations }
  end;

implementation

uses
  Tools4D, Tools4D.Router, View.Fundo, System.MyUtils, Tools4D.Types, Model.Connection,
  System.SysUtils;

{ TControllerEntidade }

procedure TControllerEntidade.Append;
begin
  //verifica se existe uma transacao ativa com a tabela;
  if Database.InEditModes(FModelEntidade.DataSet) then
  begin
    MyMessage.Show('Incluir',Concat('Já existe uma operação de inclusão ou edição em andamento.',sLineBreak,
      'Antes de prosseguir, cancele a operação atual.'),mtAtencao);
    Exit;
  end;
  FModelEntidade.Append;
end;

procedure TControllerEntidade.ApplyUpdates(MaxErros: Integer);
begin
  FModelEntidade.ApplyUpdates(MaxErros);
end;

function TControllerEntidade.CanApplyUpdates: Boolean;
var
  LQuery: TDataSet;
begin
  Result := False;
  //
  LQuery := Conexao.Factory.DataSet.Query(modelConnection.FConnQuery).AsDataSet;
  try
    //verifica se já existe um registro com o mesmo ID na tabela;
    //  se existir, interrompe a operação.
    //  a função retorna false se existe e true se não existe;
    Result := ExistsId(LQuery);
    if not Result then
      Exit;
    //verifica se já existe um registro com o mesmo nome na tabala;
    //  se existir, questiona o usuário se deseja continuar com a inclusão.
    //  a função retorna false se o usuário optar por não salvar o registro
    //  com um nome que já existe na tabela e true se optar por salvar;
    Result := ExistsName(LQuery);
    if not Result then
      Exit;
    //define o resultado da função como true e a inclusão será feita;
    Result := True;
  finally
    if Assigned(LQuery) then
      LQuery.Free;
  end;
end;

procedure TControllerEntidade.Cancel;
begin
  FModelEntidade.Cancel;
end;

procedure TControllerEntidade.Close;
begin
  FModelEntidade.Close;
end;

constructor TControllerEntidade.Create(AModelEntidade: iModelEntidade);
begin
  FModelEntidade := AModelEntidade;
end;

procedure TControllerEntidade.Delete;
begin
  FModelEntidade.Delete;
end;

destructor TControllerEntidade.Destroy;
begin

  inherited;
end;

function TControllerEntidade.ExistsId(AQuery: TDataSet): Boolean;
begin
  Result := True;
  var LFieldId: string        := FModelEntidade.Field_ID;
  var LTableName: string      := FModelEntidade.TableName;
  var LValueId: string        := FModelEntidade.DataSet.FieldByName(LFieldId).AsString;
  var LFieldType: TFieldType  := FModelEntidade.DataSet.FieldByName(LFieldId).DataType;

  if (LTableName = '') and (LFieldId = '') then
  begin
    MyMessage.Error('Existe Código','Não foi possível objeter o nome da tabela e do campo.');
    Exit;
  end;

  var LCmdSQL: string := Concat('SELECT COUNT(',LFieldId,') FROM ',LTableName,' WHERE ',LFieldId,' = ',
                                IfThen(LFieldType in _StringField,LValueId.QuotedString,LValueId));
  Result := Database.DataSet(AQuery).Open(LCmdSQL,LFieldId,'0');
end;

function TControllerEntidade.ExistsName(AQuery: TDataSet): Boolean;
begin
  Result := True;
  var LFieldName: string        := FModelEntidade.Field_Name;
  var LTableName: string      := FModelEntidade.TableName;
  var LValueId: string        := FModelEntidade.DataSet.FieldByName(LFieldName).AsString;
  var LFieldType: TFieldType  := FModelEntidade.DataSet.FieldByName(LFieldName).DataType;

  if (LTableName = '') and (LFieldName = '') then
  begin
    MyMessage.Error('Existe Código','Não foi possível objeter o nome da tabela e do campo.');
    Exit;
  end;

  var LCmdSQL: string := Concat('SELECT COUNT(',LFieldName,') FROM ',LTableName,' WHERE ',LFieldName,' = ',
                                IfThen(LFieldType in _StringField,LValueId.QuotedString,LValueId));
  Result := Database.DataSet(AQuery).Open(LCmdSQL,LFieldName,'0');
end;

class function TControllerEntidade.New(AModelEntidade: iModelEntidade) : iControllerEntidade;
begin
  Result := Self.Create(AModelEntidade);
end;

procedure TControllerEntidade.Open(AValue: string);
begin
  FModelEntidade.Open(AValue);
end;

procedure TControllerEntidade.OpenWhere(const AWhere, AOrderBy: string);
begin
  FModelEntidade.OpenWhere(AWhere,AOrderBy);
end;

end.
