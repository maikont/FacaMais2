unit Controller.CadTab.Functions;

interface

uses
  Data.DB,
  DelphiTools.Types,
  ormbr.container.dataset.interfaces;

type
  iCadTabFunctions = interface
  ['{4FEB004E-2FA3-4441-AACF-58DBDCD8E646}']
    function CanSave(ADataSet:TDataSet; AActionState:TActionState): Boolean;
    procedure SetFieldName(const Value: string);
    procedure SetFieldId(const Value: string);
    procedure SetTableName(const Value: string);
  end;

  TCadTabFunctions = class(TInterfacedObject, iCadTabFunctions)
  private
  { Private declarations }
    FFieldId: string;
    FFieldName: string;
    FTableName: string;
    function ExistId(ADataSet: TDataSet; AValueId: string; AActionState: TActionState): Boolean;
    function ExistName(ADataSet: TDataSet; AValueName: string; AActionState: TActionState): Boolean;
    function ExistValue(ADataSet: TDataSet; AFieldName: string; AValue: string; AActionState: TActionState): Boolean;
    function RequiredFields(ATable: TDataSet): Boolean;
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iCadTabFunctions;
  { iCadTabFunctions declarations }
    function CanSave(ADataSet:TDataSet; AActionState:TActionState): Boolean;
    procedure SetFieldName(const Value: string);
    procedure SetFieldId(const Value: string);
    procedure SetTableName(const Value: string);
  protected
  { Protected declarations }
  end;

implementation

uses
  dbConexao.Factory.DataSet,
  DelphiTools,
  Model.Connection,
  System.MyUtils,
  System.SysUtils;

{ TCadTabFunctions }

function TCadTabFunctions.CanSave(ADataSet:TDataSet; AActionState:TActionState): Boolean;
var
  LDataSet: TDataSet;
begin
  Result := False;
  LDataSet := TDataSet(TdbConexaoFactoryDataSet.New.DataSet.Query(modelConnection.FConnQuery));
  ADataSet.DisableControls;
  try
    Result := RequiredFields(ADataSet);
    if (not Result) or (FTableName = '') then
      Exit;
    if (FFieldId <> '') and (AActionState = asInsert) then
    begin
      Result := not ExistId(LDataSet,ADataSet.FieldByName(FFieldId).AsString,AActionState);
      if not Result then
        Exit;
    end;
    if (FFieldName <> '') and (AActionState = asInsert) then
    begin
      Result := not ExistName(LDataSet,ADataSet.FieldByName(FFieldName).AsString,AActionState);
      if not Result then
        Exit;
    end;
  finally
    if Assigned(LDataSet) then LDataSet.Free;
    ADataSet.EnableControls;
  end;
end;

constructor TCadTabFunctions.Create;
begin
  FFieldId := '';
  FFieldName := '';
  FTableName := '';
end;

destructor TCadTabFunctions.Destroy;
begin

  inherited;
end;

function TCadTabFunctions.ExistId(ADataSet: TDataSet; AValueId: string;
  AActionState: TActionState): Boolean;
begin
  Result := ExistValue(ADataSet,FFieldId,AValueId,AActionState);
  if Result then
    MyMessage.Error('Salvar',Concat('O código ',AValueId,' já existe na tabela ',FTableName,sLineBreak,
                    'Defina outro código e tente salvar novamente.'));
end;

function TCadTabFunctions.ExistName(ADataSet: TDataSet; AValueName: string;
  AActionState: TActionState): Boolean;
begin
  Result := ExistValue(ADataSet,FFieldName,AValueName,AActionState);
  if Result then
    Result := MyMessage.WinDialog('Salvar',dtYesNo,
                Concat('Já existe um registro com o mesmo nome.',sLineBreak,sLineBreak,'Deseja continuar?'));
end;

function TCadTabFunctions.ExistValue(ADataSet: TDataSet; AFieldName: string; AValue: string; AActionState: TActionState): Boolean;
var
  LCmdSQL: string;
begin
  Result := False;
  if (AActionState=asEdit) or (FFieldId='') then
    Exit;
  LCmdSQL := Concat('SELECT COUNT(',AFieldName,') FROM ',FTableName,' WHERE ',AFieldName,' = ',AValue.QuotedString);
  Result := ToolDB.DataSet(ADataSet).Open(LCmdSQL,AFieldName,'0');
end;

class function TCadTabFunctions.New: iCadTabFunctions;
begin
  Result := Self.Create;
end;

function TCadTabFunctions.RequiredFields(ATable: TDataSet): Boolean;
var
  i: Integer;
  LFieldFlags: TFieldFlags;
  LRequiredFields: string;
begin
  Result := False;
  LRequiredFields := '';
  if not Assigned(ATable) then
    Exit;
  for i := 0 to ATable.FieldCount - 1 do
  begin
    LFieldFlags := FieldFlag(ATable.Fields.Fields[i].Tag);
    if ((flRequired in LFieldFlags) or
        (ATable.Fields.Fields[i].AsString = '')) and
       (ATable.Fields.Fields[i].Required)
    then
      LRequiredFields := AddMessage(LRequiredFields,ATable.Fields.Fields[i].AsString,sLineBreak);
  end;
  Result := (LRequiredFields='');
  if not Result then
    MyMessage.Show('Salvar',mtAtencao,
      Concat('Campo obrigatórios devem ser preenchidos:',   sDblLineBreack,
             'O(s) campo(s) ', sLineBreak, LRequiredFields, sLineBreak,
             'deve(m) ser preenchido(s)'));
end;

procedure TCadTabFunctions.SetFieldId(const Value: string);
begin
  FFieldId := Value;
end;

procedure TCadTabFunctions.SetFieldName(const Value: string);
begin
  FFieldName := Value;
end;

procedure TCadTabFunctions.SetTableName(const Value: string);
begin
  FTableName := Value;
end;

end.
