unit APPdb.Table;

interface

type
  TdbTable = (
    tbGrupoProduto,
    tbPessoa,
    tbProduto,
    tbProdutoFachete,
    tbProdutoFacheteMedida,
    tbProdutoVira,
    tbSubGrupoProduto
  );

  function TableName(AdbTable : TdbTable) : string;

implementation

function TableName(AdbTable : TdbTable) : string;
begin
  case AdbTable of
    tbGrupoProduto: Result := '';
    tbPessoa: Result := '';
    tbProduto: Result := 'PRODUTO';
    tbProdutoFachete: Result := 'PRODUTO_FACHETE';
    tbProdutoFacheteMedida: Result := 'PRODUTO_FACHETE_MEDIDA';
    tbProdutoVira: Result := 'PRODUTO_VIRA';
    tbSubGrupoProduto: Result := '';
  else
    Result := '';
  end;
end;

end.
