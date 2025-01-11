unit System.MyUtils;

interface

uses
  Data.DB,
  MessageBox,
  Search.Types,
  System.Classes,
  System.MyUtils.Browse,
  Tools4D.Types;

  function CanCloseForm(ACaption: string; ATag: Integer = 0): Boolean;
  function FactoryQuery: TDataSet;
  function MappingName(ACaption:string): string;
  function MyDialog(AComponent_CODE, AComponent_DESCRIPTION: TComponent; AKey: Word): iMyBrowseDialog;
  function MyGetValue(AComponent_CODE, AComponent_DESCRIPTION: TComponent; AResultType: TResultType = rtDescription): iMyBrowseGetValue;
  function MyMessage: iMessageBox;
  function MySelect(const AField, AFrom, AWhere : string): string;

const
  //tratamento para todos os botões,
  //  exceto salvar e cancelar;
  _BtnActionsVisible = [asConsult,asCancel,asNull];
//  _BtnConsultVisible = [asConsult,asCancel,asNull];
  //tratamento dos botões salvar e cancelar;
  _BtnCancelVisible = [asConsult,asEdit,asDelete,asInsert];
  _BtnSaveVisible = [asEdit,asInsert];
  _BtnSaveLeft = 326;//141;
  _BtnCancelLeft = 456;//271;
  _EnableCadCod = [asConsult,asEdit,asDelete,asInsert];
  _EnabledControl = [asEdit,asInsert];

implementation

uses
  Model.Connection,
  System.SysUtils,
  Tools4D,
  Tools4D.Router,
  Vcl.Forms,
  View.Base.DB.Cad,
  View.Fundo,
  View.Principal;

{ MyUtils }

function CanCloseForm(ACaption: string; ATag: Integer = 0): Boolean;
var
  LForm: TForm;
begin
  Result := True;
  if ACaption = '' then
    Exit;
  LForm := Forms.GetForm(ACaption,ATag);
  if LForm.InheritsFrom(TViewBaseDBCad) then
  begin
    if Database.InEditModes(TViewBaseDBCad(LForm).FModelEntidade.DataSet) then
      Result := MyMessage.Dialog(ACaption,
                  Concat('O formulário está em modo de edição.',sLineBreak,
                  'Fechá-lo neste momento fará com que as informações que ',
                  'não foram salvas sejam perdidas.',sDblLineBreak,
                  'Deseja fechar o formulário mesmo assim?'),dfNo,mdYesNo);
  end;
end;

function MyDialog(AComponent_CODE, AComponent_DESCRIPTION: TComponent; AKey: Word): iMyBrowseDialog;
begin
  Result := TMyBrowseDialog.New(AComponent_CODE,AComponent_DESCRIPTION,AKey);
end;

function MyGetValue(AComponent_CODE, AComponent_DESCRIPTION: TComponent; AResultType: TResultType = rtDescription): iMyBrowseGetValue;
begin
  Result := TMyBrowseGetValue.New(AComponent_CODE,AComponent_DESCRIPTION,AResultType);
end;

function MyMessage: iMessageBox;
begin
  Result := TMessageBox.New(ViewFundo);
end;

function MySelect(const AField, AFrom, AWhere : string): string;
begin
  Result := Database.Connection(modelConnection.FConnQuery).Select(AField,AFrom,AWhere);
end;

function FactoryQuery: TDataSet;
begin
  Result := Conexao.Factory.DataSet.Query(modelConnection.FConnQuery).AsDataSet;
end;

function MappingName(ACaption:string): string;
begin
  Result := ACaption;
  Result := StringReplace(Result,' ',   '',[rfReplaceAll]);
  Result := StringReplace(Result,'act', '',[rfReplaceAll]);
  Result := StringReplace(Result,'catmenu', '',[rfReplaceAll]);
  Result := NumerRemove(Result);
end;

end.
