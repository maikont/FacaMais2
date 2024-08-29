unit Model.Entidade.Mapping;

interface

type
  iModelEntidadeMapping = interface
  ['{0C1E36E3-632C-423A-A530-95D56F45CFAC}']
    function NameColumn: string;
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
    function NameColumn: string;
    function PrimaryKey: string;
    function TableName: string;
  protected
  { Protected declarations }
  end;

implementation

uses
  dbcbr.mapping.classes, dbcbr.mapping.explorer, System.StrUtils, Tools4D;

{ TModelEntidadeMapping }

constructor TModelEntidadeMapping.Create(AClass: TClass);
begin
  FClass := AClass;
end;

destructor TModelEntidadeMapping.Destroy;
begin

  inherited;
end;

function TModelEntidadeMapping.NameColumn: string;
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
//        Result := IfThen(Result='',LColumnList[i].ColumnName,Concat(Result,',',LColumnList[i].ColumnName));
      end;
  end;
end;

class function TModelEntidadeMapping.New(AClass: TClass) : iModelEntidadeMapping;
begin
  Result := Self.Create(AClass);
end;

function TModelEntidadeMapping.PrimaryKey: string;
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
//      Result := IfThen(Result='',LPK_Mapping.Columns[i],Concat(Result,',',LPK_Mapping.Columns[i]));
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
