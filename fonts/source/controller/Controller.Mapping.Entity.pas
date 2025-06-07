unit Controller.Mapping.Entity;

interface

type
  iMappingEntity = interface
  ['{0C1E36E3-632C-423A-A530-95D56F45CFAC}']
    function Column_ID: string;
    function Column_NAME: string;
    function DisplayFormat(AColumnName: string): string;
    function MaskEdit(AColumnName: string): string;
    function Table_NAME: string;
  end;

  TMappingEntity = class(TInterfacedObject, iMappingEntity)
  private
  { Private declarations }
    FClass: TClass;
  public
  { Public declarations }
    constructor Create(AClass: TClass);
    destructor Destroy; override;
    class function New(AClass: TClass) : iMappingEntity;
  { declarations of iMappingEntity }
    function Column_ID: string;
    function Column_NAME: string;
    function DisplayFormat(AColumnName: string): string;
    function MaskEdit(AColumnName: string): string;
    function Table_NAME: string;
  protected
  { Protected declarations }
  end;

implementation

uses
  // OrmBr
  dbcbr.mapping.classes,
  dbcbr.mapping.explorer,
  //
  System.Classes,
  System.StrUtils,
  Unitool.Base, Unitool.Base.Constants;

{ TMappingEntity }

function TMappingEntity.Column_ID: string;
var
  LPK_Mapping: TPrimaryKeyMapping;
  i: Integer;
begin
  Result := '';
  if not Assigned(FClass) then
    Exit;
  LPK_Mapping := TMappingExplorer.GetMappingPrimaryKey(FClass);
  if LPK_Mapping <> nil then
  begin
    for i := 0 to Pred(LPK_Mapping.Columns.Count) do
    begin
      Result := LPK_Mapping.Columns[i];
      Break;
    end;
  end;
end;

function TMappingEntity.Column_NAME: string;
var
  LColumnList: TColumnMappingList;
  i: Integer;
begin
  Result := '';
  if not Assigned(FClass) then
    Exit;

  LColumnList := TMappingExplorer.GetMappingColumn(FClass);
  if LColumnList <> nil then
  begin
    for i := 0 to Pred(LColumnList.Count) do
      if FindStr(LColumnList[i].ColumnName,_ColumnsName) then
      begin
        Result := LColumnList[i].ColumnName;
        Break;
      end;
  end;
end;

constructor TMappingEntity.Create(AClass: TClass);
begin
  FClass := AClass;
end;

destructor TMappingEntity.Destroy;
begin

  inherited;
end;

function TMappingEntity.DisplayFormat(AColumnName: string): string;
var
  LColumnList: TColumnMappingList;
  i: Integer;
begin
  Result := '';
  if (not Assigned(FClass)) or (AColumnName = '') then
    Exit;

  LColumnList := TMappingExplorer.GetMappingColumn(FClass);
  if LColumnList <> nil then
  begin
    for i := 0 to Pred(LColumnList.Count) do
      if LColumnList[i].ColumnName = AColumnName then
      begin
        Result := LColumnList[i].ColumnDictionary.DisplayFormat;
        Break;
      end;
  end;
end;

function TMappingEntity.MaskEdit(AColumnName: string): string;
var
  LColumnList: TColumnMappingList;
  i: Integer;
begin
  Result := '';
  if (not Assigned(FClass)) or (AColumnName = '') then
    Exit;

  LColumnList := TMappingExplorer.GetMappingColumn(FClass);
  if LColumnList <> nil then
  begin
    for i := 0 to Pred(LColumnList.Count) do
      if LColumnList[i].ColumnName = AColumnName then
      begin
        Result := LColumnList[i].ColumnDictionary.EditMask;
        Break;
      end;
  end;
end;

class function TMappingEntity.New(AClass: TClass) : iMappingEntity;
begin
  Result := Self.Create(AClass);
end;

function TMappingEntity.Table_NAME: string;
var
  LTableMapping: TTableMapping;
begin
  Result := '';
  if not Assigned(FClass) then
    Exit;

  LTableMapping := TMappingExplorer.GetMappingTable(FClass);
  if LTableMapping <> nil then
    Result := LTableMapping.Name;
end;

end.
