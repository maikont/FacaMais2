unit System.MyUtils;

interface

uses
  MessageBox,
  Tools4D.Types;

  function MyMessage:iMessageBox;
  function MappingName(ACaption:string): string;

const
  BtnIncluirVisible = [asCancel,asDelete];
  BtnAlterarVisible = [asCancel,asDelete];
  BtnRecursosVisible = [asCancel,asConsulting,asDelete];
  BtnExcluirVisible = [asCancel,asDelete];
  BtnBuscarVisible = [asCancel,asDelete];
  BtnProcurarVisible = [asCancel,asDelete];
  BtnSalvarVisible = [asEdit,asInsert,asDelete];
  BtnDesfazerVisible = [asEdit,asConsulting,asDelete,asInsert];

implementation

uses
  Tools4D,
  Tools4D.Router,
  System.SysUtils,
  View.Fundo,
  View.Principal;

function MyMessage: iMessageBox;
begin
  Result := TMessageBox.New(ViewFundo);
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
