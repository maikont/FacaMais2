unit Helper;

interface

uses
  Data.DB,
  Helper.Browser,
  Helper.GetValue,
  System.Classes,
  Unitool.Base.Types,
  Unitool.Message,
  Unitool.Search.Types;

  function HBrowser(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AKey: Word): iHBrowser;
  function HCanCloseForm(ACaption: string; ATag: Integer=0): Boolean;
  function HFactoryQuery: TDataSet;
  function HGetConnectionQuery: TComponent;
  function HGetValue(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AResultType: TResultType=rtDescription): iHGetValue;
  function HMappingName(ACaption: string): string;
  function HMessage: iUMessage;
  function HSelect(ATableName,AFieldName,AFilterText: string): string;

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

{ Helper }

function HBrowser(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AKey: Word): iHBrowser;
begin
  Result := THBrowser.New(AComponent_CODE,AComponent_DESCRIPTION,AKey);
end;

function HCanCloseForm(ACaption: string; ATag: Integer=0): Boolean;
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

function HFactoryQuery: TDataSet;
begin
  Result := UNodusDB.Factory.DataSet.Query(modelConnection.FConnQuery).AsDataSet;
end;

function HGetConnectionQuery: TComponent;
begin
  Result := modelConnection.FConnQuery;
end;

function HGetValue(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AResultType: TResultType=rtDescription): iHGetValue;
begin
  Result := THGetValue.New(AComponent_CODE,AComponent_DESCRIPTION,AResultType);
end;

function HMappingName(ACaption: string): string;
begin
  Result := ACaption;
  Result := StringReplace(Result,' ','',[rfReplaceAll]);
  Result := StringReplace(Result,'act','',[rfReplaceAll]);
  Result := StringReplace(Result,'catmenu','',[rfReplaceAll]);
  Result := StringReplace(Result,'menu','',[rfReplaceAll]);
  Result := NumerRemove(Result);
end;

function HMessage: iUMessage;
begin
  Result := TUMessage.New(ViewFundo);
end;

function HSelect(ATableName,AFieldName,AFilterText: string): string;
begin
  Result := UNodusDB.Manager.Helper(modelConnection.FConnQuery).Select(ATableName,AFieldName,AFilterText);
end;

end.
