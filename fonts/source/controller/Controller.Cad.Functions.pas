unit Controller.Cad.Functions;

interface

uses
  Data.DB,
  ormbr.container.dataset.interfaces,
  Unitool.Base.Types;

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
  App.Manager,
  Model.Connection,
  System.SysUtils,
  Unitool.Base,
  Unitool.Base.Router;

{ TCadTabFunctions }

function TCadTabFunctions.CanSave(ADataSet:TDataSet; AActionState:TActionState): Boolean;
var
  LDataSet: TDataSet;
begin
  Result := False;
  LDataSet := Manager.CreateQuery;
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
    if Assigned(LDataSet) then
      LDataSet.Free;
    ADataSet.EnableControls;
  end;
end;

constructor TCadTabFunctions.Create;
begin
  FFieldId := '';
  FFieldName := '';
  FTableName := '';
end;

function TCadTabFunctions.ExistId(ADataSet: TDataSet; AValueId: string;
  AActionState: TActionState): Boolean;
begin
  Result := ExistValue(ADataSet,FFieldId,AValueId,AActionState);
  if Result then
  begin
    Manager.NewMessage.Warning('Salvar',
      'O código ' +AValueId +' já existe na tabela ' +FTableName +sLineBreak +
      'Defina outro código e tente salvar novamente!');
  end;
end;

function TCadTabFunctions.ExistName(ADataSet: TDataSet; AValueName: string;
  AActionState: TActionState): Boolean;
begin
  Result := ExistValue(ADataSet,FFieldName,AValueName,AActionState);
  if Result then
  begin
    Manager.NewMessage.Dialog('Salvar',
      'Já existe um registro com o mesmo Nome/Descrição na tabela ' +FTableName +sLineBreak +
      'Deseja salvar mesmo assim?',mdYesNo,mtyWarning);
  end;
end;

function TCadTabFunctions.ExistValue(ADataSet: TDataSet; AFieldName: string; AValue: string; AActionState: TActionState): Boolean;
var
  LCmdSQL: string;
begin
  Result := False;
  if (AActionState=asEdit) or (FFieldId='') then
    Exit;
  LCmdSQL := Concat('SELECT COUNT(',AFieldName,') FROM ',FTableName,' WHERE ',AFieldName,' = ',AValue.QuotedString);
  Result := UNodusDB.Manager.DataSet(ADataSet).Open(LCmdSQL,AFieldName,'0');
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
  begin
    Manager.NewMessage.Show('Salvar',
      'Campos obrigatórios devem ser preenchidos:' +sDblLineBreak +
      'O(s) campo(s): ' +sLineBreak +LRequiredFields +sLineBreak +
      ' devem ser preenchido(s).', mtyWarning);
  end;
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
