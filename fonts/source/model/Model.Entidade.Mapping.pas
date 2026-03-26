unit Model.Entidade.Mapping;

interface

type
  iModelEntidadeMapping = interface
  ['{0C1E36E3-632C-423A-A530-95D56F45CFAC}']
    function ColumnID: string;
    function ColumnName: string;
    function DisplayFormat(AColumnName: string): string;
    function MaskEdit(AColumnName: string): string;
    function PrimaryKey: string;
    function TableName: string;
  end;

  TModelEntidadeMapping = class(TInterfacedObject, iModelEntidadeMapping)
  private
  { Private declarations }
    FClass: TClass;
  public
  { Public declarations }
    constructor Create(AClass: TClass);
    destructor Destroy; override;
    class function New(AClass: TClass) : iModelEntidadeMapping;
  { declarations of iModelEntidadeMapping }
    function ColumnID: string;
    function ColumnName: string;
    function DisplayFormat(AColumnName: string): string;
    function MaskEdit(AColumnName: string): string;
    function PrimaryKey: string;
    function TableName: string;
  protected
  { Protected declarations }
  end;

implementation

uses
  dbcbr.mapping.classes,
  dbcbr.mapping.explorer,
  System.StrUtils,
  Unitool.Base;

{ TModelEntidadeMapping }

constructor TModelEntidadeMapping.Create(AClass: TClass);
begin
  FClass := AClass;
end;

destructor TModelEntidadeMapping.Destroy;
begin

  inherited;
end;

function TModelEntidadeMapping.DisplayFormat(AColumnName: string): string;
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

function TModelEntidadeMapping.MaskEdit(AColumnName: string): string;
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

function TModelEntidadeMapping.ColumnID: string;
begin

end;

function TModelEntidadeMapping.ColumnName: string;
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

class function TModelEntidadeMapping.New(AClass: TClass) : iModelEntidadeMapping;
begin
  Result := Self.Create(AClass);
end;

function TModelEntidadeMapping.PrimaryKey: string;
var
  LPKMapping: TPrimaryKeyMapping;
  i: Integer;
begin
  Result := '';
  if not Assigned(FClass) then
    Exit;

  LPKMapping := TMappingExplorer.GetMappingPrimaryKey(FClass);
  if LPKMapping <> nil then
  begin
    for i := 0 to Pred(LPKMapping.Columns.Count) do
    begin
      Result := LPKMapping.Columns[i];
      Break;
//      Result := IfThen(Result='',LPKMapping.Columns[i],Concat(Result,',',LPKMapping.Columns[i]));
    end;

  end;
end;

function TModelEntidadeMapping.TableName: string;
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
