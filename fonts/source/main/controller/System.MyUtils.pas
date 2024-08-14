unit System.MyUtils;

interface

uses
  DelphiTools.Message,
  DelphiTools.Types;

  function MyMessage:iDMessage;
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
  DelphiTools,
  System.SysUtils,
  View.Fundo,
  View.Main;

function MyMessage:iDMessage;
begin
  Result := TDMessage.New(ViewFundo);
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
