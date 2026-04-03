unit App.Manager;

interface

uses
  Data.DB,
  App.Browser,
  App.Browser.Tables,
  App.GetValue,
  System.Classes,
  Unitool.Base.Types,
  Unitool.Message,
  Unitool.Search.Types;

type
  iManager = interface
  ['{7A118961-06AE-4069-9C77-1EDF8A888854}']
    function CanCloseForm(ACaption: string; ATag: Integer=0): Boolean;
    function CreateQuery: TDataSet;
    function GetConnectionQuery: TComponent;
    function MappingName(AName: string): string;
    function Select(ATableName,AFieldName,AFilterText: string): string;
    procedure CardChange(ACardPanel: TObject;AName: string);
    //interfaces
    function NewBrowser(AComponentCODE,AComponentDESCRIPTION: TComponent; AKey: Word): iAppBrowser;
    function NewBrowserTable: iAppBrowserTables;
    function NewGetValue(AComponentCODE,AComponentDESCRIPTION: TComponent; AResultType: TResultType=rtDescription): iAppGetValue;
    function NewMessage: iUMessage;
  end;

  TManager = class(TInterfacedObject, iManager)
  private
  { Private declarations }
  public
  { Public declarations }
    class function New: iManager;
  { declarations of iManager }
    function CanCloseForm(ACaption: string; ATag: Integer=0): Boolean;
    function CreateQuery: TDataSet;
    function GetConnectionQuery: TComponent;
    function MappingName(AName: string): string;
    function Select(ATableName,AFieldName,AFilterText: string): string;
    procedure CardChange(ACardPanel: TObject;AName: string);
    //interfaces
    function NewBrowser(AComponentCODE,AComponentDESCRIPTION: TComponent; AKey: Word): iAppBrowser;
    function NewBrowserTable: iAppBrowserTables;
    function NewGetValue(AComponentCODE,AComponentDESCRIPTION: TComponent; AResultType: TResultType=rtDescription): iAppGetValue;
    function NewMessage: iUMessage;
  protected
  { Protected declarations }
  end;

  //método público:
  function Manager: iManager;

const
  //  tratamento para todos os botões,
  //    exceto salvar e cancelar;
  _BtnActionsVisible = [asConsult,asCancel,asNull];
  //  tratamento dos botões salvar e cancelar;
  _BtnCancelVisible = [asConsult,asEdit,asDelete,asInsert];
  _BtnSaveVisible = [asEdit,asInsert];
  _BtnSaveLeft = 326;   //141;
  _BtnCancelLeft = 456; //271;
  _EnableCadCod = [asConsult,asEdit,asDelete,asInsert];
  _EnabledControl = [asEdit,asInsert];

implementation

uses
  Firedac.Comp.Client,
  Model.Connection,
  System.SysUtils,
  Unitool.Base,
  Unitool.Base.Router,
  Vcl.Forms,
  View.Base.DB.Cad,
  View.Fundo;

function Manager: iManager;
begin
  Result := TManager.New;
end;

{ TManager }

function TManager.CanCloseForm(ACaption: string; ATag: Integer): Boolean;
var
  LForm: TForm;
begin
  Result := True;
  if ACaption = '' then
    Exit;
  LForm := UComponent.Form.GetForm(ACaption,ATag);
  if LForm.InheritsFrom(TViewBaseDBCad) then
  begin
    if UNodusDB.Manager.DataSet(TViewBaseDBCad(LForm).FModelEntidade.DataSet).InEditModes then
    begin
      Result := UMessage.Dialog(ACaption,
                  'O formulário está em modo de edição.' +sLineBreak +
                  'Fechá-lo neste momento fará com que as informações que ' +
                  'não foram salvas sejam perdidas.' +sDblLineBreak +
                  'Deseja fechar o formulário mesmo assim?', dfNo,mdYesNo);
    end;
  end;
end;

procedure TManager.CardChange(ACardPanel: TObject; AName: string);
begin
  UComponent.CardPanel(ACardPanel).CardChange('card' +MappingName(AName));
end;

function TManager.CreateQuery: TDataSet;
begin
  Result := UNodusDB.Factory.DataSet.Query(GetConnectionQuery).AsDataSet;
end;

function TManager.GetConnectionQuery: TComponent;
begin
  Result := modelConnection.FConnQuery;
end;

function TManager.MappingName(AName: string): string;
begin
  Result := AName;
  Result := StringReplace(Result,' ','',[rfReplaceAll]);
  Result := StringReplace(Result,'act','',[rfReplaceAll]);
  Result := StringReplace(Result,'catmenu','',[rfReplaceAll]);
  Result := StringReplace(Result,'menu','',[rfReplaceAll]);
  Result := NumerRemove(Result);
end;

class function TManager.New: iManager;
begin
  Result := Self.Create;
end;

function TManager.NewBrowser(AComponentCODE, AComponentDESCRIPTION: TComponent;
  AKey: Word): iAppBrowser;
begin
  Result := TAppBrowser.New(AComponentCODE,AComponentDESCRIPTION,AKey);
end;

function TManager.NewBrowserTable: iAppBrowserTables;
begin
  Result := TAppBrowserTables.New;
end;

function TManager.NewGetValue(AComponentCODE,
  AComponentDESCRIPTION: TComponent;
  AResultType: TResultType): iAppGetValue;
begin
  Result := TAppGetValue.New(AComponentCODE,AComponentDESCRIPTION,AResultType);
end;

function TManager.NewMessage: iUMessage;
begin
  Result := TUMessage.New(ViewFundo);
end;

function TManager.Select(ATableName, AFieldName, AFilterText: string): string;
begin
  Result := UNodusDB.Manager.Helper(GetConnectionQuery).Select(ATableName,AFieldName,AFilterText);
end;

end.
