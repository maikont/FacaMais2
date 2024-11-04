unit Controller.Cad.Comum;

interface

uses
  Data.DB,
  System.Classes;

type
  iControllerCadComum = interface
  ['{D1EA48A3-ED05-4291-8648-66558B1E9BE7}']
    function DoGetValue(ASender, AReturner: TComponent): Boolean;
    function EnquadramentoGetText(const ASender: TField) : string;
    function EnquadramentoSetText(const AText: string) : string;
    function InEditMode(ADataSet: TDataSet): Boolean;
    function GetReturnedName(ASender: TComponent): string;
    procedure ConsultaCNPJ(ADataSet: TDataSet; ACNPJ: string);
    procedure editIdEnter(ASender: TComponent; AStatusBar: TComponent; APanel: Integer = 0);
    procedure editIdExit(ASender, AReturner: TComponent; AStatusBar: TComponent; APanel: Integer = 0);
    procedure editIdKeyDown(ASender: TComponent; var AKey: Word; AShift: TShiftState);
  end;

  TControllerCadComum = class(TInterfacedObject, iControllerCadComum)
  private
  { Private declarations }
    function IdEstado(ACodIbge: string): string;
    function IdPais(ACodSped: string): string;
    function GetIdEnquadramento(AEnquadramento: string): string;
    function ValueNullOrDifferent(AFieldName, AValueOld, AValueNew: string): Boolean;
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iControllerCadComum;
  { declarations of iControllerCadComum }
    function DoGetValue(ASender, AReturner: TComponent): Boolean;
    function EnquadramentoGetText(const ASender: TField) : string;
    function EnquadramentoSetText(const AText: string) : string;
    function InEditMode(ADataSet: TDataSet): Boolean;
    function GetReturnedName(ASender: TComponent): string;
    procedure ConsultaCNPJ(ADataSet: TDataSet; ACNPJ: string);
    procedure editIdEnter(ASender: TComponent; AStatusBar: TComponent; APanel: Integer = 0);
    procedure editIdExit(ASender, AReturner: TComponent; AStatusBar: TComponent; APanel: Integer = 0);
    procedure editIdKeyDown(ASender: TComponent; var AKey: Word; AShift: TShiftState);
  end;

implementation

uses
  CadastroCNPJ,
  CadastroCNPJ.Classes.Cadastro,
  Controller.Cad.Comum.KeyDown,
  System.MyUtils,
  System.StrUtils,
  System.SysUtils,
  Tools4D,
  Tools4D.Router,
  Vcl.StdCtrls,
  Vcl.Controls,
  Vcl.Forms;

{ TControllerCadComum }

procedure TControllerCadComum.ConsultaCNPJ(ADataSet: TDataSet; ACNPJ: string);
var
  FCNPJCadastro: TCNPJCadastro;
begin
  Screen.Cursor := crHourGlass;
  if (not InEditMode(ADataSet)) or (ACNPJ = '') then
  begin
    MyMessage.Error('Consulta CNPJ','O componente DataSet não está em modo de editção ou o CNPJ não foi informado.');
    Exit;
  end;
  try
    FCNPJCadastro := TCadastroCNPJ.New(ACNPJ).CNPJws.CNPJCadastro;
    if Assigned(FCNPJCadastro) then
    begin
      with ADataSet do
      begin
        FieldByName('NOME').AsString := FCNPJCadastro.RazaoSocial;
        FieldByName('FANTASIA').AsString := FCNPJCadastro.Fantasia;
        FieldByName('CNPJ').AsString := FCNPJCadastro.CNPJ;
        FieldByName('IE').AsString := FCNPJCadastro.IE;
        FieldByName('ID_ENQUADRAMENTO').AsString := GetIdEnquadramento(FCNPJCadastro.Enquadramento);
        FieldByName('DATA_FUNDACAO').AsString := FCNPJCadastro.DataInicioAtividade;
        FieldByName('LOGRADOURO').AsString := FCNPJCadastro.EndLogradouro;
        FieldByName('NUMERO').AsString := FCNPJCadastro.EndNumero;
        FieldByName('COMPLEMENTO').AsString := FCNPJCadastro.EndComplemento;
        FieldByName('BAIRRO').AsString := FCNPJCadastro.EndBairro;
        FieldByName('CEP').AsString := FCNPJCadastro.EndCep;
        FieldByName('ID_CIDADE').AsString := FCNPJCadastro.EndCidadeIbge;
        FieldByName('ID_ESTADO').AsString := FCNPJCadastro.EndEstadoIbge;
        FieldByName('ID_PAIS').AsString := FCNPJCadastro.EndPaisSped;
        //tratamento telefone 1
        FCNPJCadastro.Telefone1 := OnlyNumber(FCNPJCadastro.Telefone1);
        if ValueNullOrDifferent('Telefone.1',FieldByName('TEL1_NUM').AsString,FCNPJCadastro.Telefone1) then
          FieldByName('TEL1_NUM').AsString := FCNPJCadastro.Telefone1;
        //tratamento telefone 2
        FCNPJCadastro.Telefone2 := OnlyNumber(FCNPJCadastro.Telefone2);
        if ValueNullOrDifferent('Telefone.2',FieldByName('TEL2_NUM').AsString,FCNPJCadastro.Telefone2) then
          FieldByName('TEL2_NUM').AsString := FCNPJCadastro.Telefone2;
        //tratamento telefone 3
        FCNPJCadastro.Telefone3 := OnlyNumber(FCNPJCadastro.Telefone3);
        if ValueNullOrDifferent('Telefone.3',FieldByName('TEL3_NUM').AsString,FCNPJCadastro.Telefone3) then
          FieldByName('TEL3_NUM').AsString := FCNPJCadastro.Telefone3;
        //tratamento email
        if ValueNullOrDifferent('Email',FieldByName('EMAIL').AsString,FCNPJCadastro.Email) then
          FieldByName('EMAIL').AsString := FCNPJCadastro.Email;
      end;
    end;
  finally
    //libera o objeto da memória
    FCNPJCadastro.Free;
    Screen.Cursor := crDefault;
  end;
end;

constructor TControllerCadComum.Create;
begin

end;

destructor TControllerCadComum.Destroy;
begin

  inherited;
end;

function TControllerCadComum.DoGetValue(ASender, AReturner: TComponent): Boolean;
begin
  with MyGetValue(ASender,AReturner) do
    case IndexStr(ExtractName(ASender),_ComponentName) of
      0: Result := EmpresaGrupo;
      1: Result := Cidade;
      2: Result := Estado;
      3: Result := Pais;
    end;
end;

procedure TControllerCadComum.editIdEnter(ASender: TComponent; AStatusBar: TComponent; APanel: Integer = 0);
begin
  WriteValue(TComponent(AStatusBar),'F9: Pesquisar | F11: Novo | F12: Alterar');
end;

procedure TControllerCadComum.editIdExit(ASender, AReturner: TComponent; AStatusBar: TComponent; APanel: Integer = 0);
begin
  if DoGetValue(ASender,AReturner) then
    WriteValue(TComponent(AStatusBar),'');
end;

procedure TControllerCadComum.editIdKeyDown(ASender: TComponent; var AKey: Word;
  AShift: TShiftState);
begin
  TControllerCadComumKeyDown.New(ASender,AKey,AShift).OnKeyDown;
end;

function TControllerCadComum.EnquadramentoGetText(
  const ASender: TField): string;
begin
  Result := '';
  case IndexStr(ASender.AsString, ['0','1','2','3']) of
    0: Result := '0.Não informado';
    1: Result := '1.Geral';
    2: Result := '2.Simples Nacional';
    3: Result := '3.Não se aplica';
  end;
end;

function TControllerCadComum.EnquadramentoSetText(const AText: string): string;
begin
  Result := '';
  if AText = '0.Não informado' then Result := '0';
  if AText = '1.Geral' then Result := '1';
  if AText = '2.Simples Nacional' then Result := '2';
  if AText = '3.Não se aplica' then Result := '3';
end;

function TControllerCadComum.GetIdEnquadramento(AEnquadramento: string): string;
begin
  case IndexStr(AEnquadramento.ToUpper,['GERAL','SIMPLES NACIONAL','MEI']) of
    0: Result := '1';
    1,2: Result := '2';
  else
    Result := '0';
  end;
end;

function TControllerCadComum.IdEstado(ACodIbge: string): string;
begin
  Result := '';
  if ACodIbge='' then
    Exit;
  var LQuery: TDataSet := FactoryQuery;
  try
    Result := Database.DataSet(LQuery).Select('ID_ESTADO','ESTADO','COD_IBGE = ' +QuotedStr(ACodIbge));
  finally
    FreeObject(LQuery);
  end;
end;

function TControllerCadComum.IdPais(ACodSped: string): string;
begin
  Result := '';
  if ACodSped='' then
    Exit;
  var LQuery: TDataSet := FactoryQuery;
  try
    Result := Database.DataSet(LQuery).Select('ID_PAIS','PAIS','COD_SPED = ' +QuotedStr(ACodSped));
  finally
    FreeObject(LQuery);
  end;
end;

function TControllerCadComum.InEditMode(ADataSet: TDataSet): Boolean;
begin
  if Assigned(ADataSet) then
    Result := Database.InEditModes(ADataSet)
  else
    Result := False;
end;

class function TControllerCadComum.New: iControllerCadComum;
begin
  Result := Self.Create;
end;

function TControllerCadComum.GetReturnedName(ASender: TComponent): string;
var
  LPrefix: array of string;
begin
  LPrefix := ['ID_'];
  Result := ExtractName(ASender);
  for var S: string in LPrefix do
    if not FindStr(Result,S) then
      Continue
    else
    begin
      Result := StringReplace(Result,S,'',[rfReplaceAll]);
      Break;
    end;
end;

function TControllerCadComum.ValueNullOrDifferent(AFieldName, AValueOld, AValueNew: string): Boolean;
begin
  Result := (AValueOld = '');
  if Result then
    Exit;
  if AValueOld <> AValueNew then
  begin
    Result := MyMessage.Dialog('Atualizar dados','O valor do campo ' +AFieldName +
      ' é diferente do obtido na pesquisa.' +sLineBreak +' Deseja atualizar?');
  end;
end;

end.
