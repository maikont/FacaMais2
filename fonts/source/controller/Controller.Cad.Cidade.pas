unit Controller.Cad.Cidade;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Search.Classes,
  Vcl.Forms;

type
  TControllerCadCidade = class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
    function GetEstadoPais: string;
    procedure IdEstadoChange(Sender: TField);
    procedure NomeChange(Sender: TField);
    procedure SetNomeCompleto;
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function SBrowse: TSBrowse;
    procedure LoadValues(AView: TForm);
    procedure SetDefaultValues;
    procedure SetFieldEvents;
  end;

implementation

uses
  Controller.Cad.Comum,
  System.MyUtils,
  System.MyUtils.BrowseClass,
  System.SysUtils,
  Tools4D, System.StrUtils;

{ TControllerCadCidade }

constructor TControllerCadCidade.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

destructor TControllerCadCidade.Destroy;
begin
  inherited;
end;

function TControllerCadCidade.GetEstadoPais: string;
var
  LEstado, LPais: string;
begin
  Result := '';
  LEstado := MySelect('SIGLA','ESTADO','ID_ESTADO = '+FDataSet.FieldByName('ID_ESTADO').AsString);
  LPais := MySelect('ABREVIACAO','PAIS','ID_PAIS = '+FDataSet.FieldByName('ID_PAIS').AsString);
  if LEstado = '' then Exit;
  Result := LEstado +' \ ' +IfThen(LEstado<>'',' \ ' +LPais,'');
end;

procedure TControllerCadCidade.IdEstadoChange(Sender: TField);
begin
  with FDataSet do
  begin
    if Sender.AsString <> '' then
    begin
      FieldByName('ID_PAIS').AsString := MySelect('ID_PAIS','ESTADO','ID_ESTADO = '+Sender.AsString);;
    end
    else
    begin
      FieldByName('ID_PAIS').Clear;
    end;
  end;
  SetNomeCompleto;
end;

procedure TControllerCadCidade.LoadValues(AView: TForm);
begin
  with FDataSet do
  begin
    if RecordCount > 0 then
    begin
      MyGetValue(FieldByName('ID_ESTADO'),AView.FindComponent('editESTADO')).Estado;
//      MyGetValue(FieldByName('ID_MICRORREGIAO'),AView.FindComponent('editMICROREGIAO')).Microregiao;
    end
    else
    begin
      ClearValue(FindComponent('editESTADO'));
//      ClearValue(FindComponent('editMICROREGIAO'));
    end;
  end;
end;

class function TControllerCadCidade.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

procedure TControllerCadCidade.NomeChange(Sender: TField);
begin
  SetNomeCompleto;
end;

function TControllerCadCidade.SBrowse: TSBrowse;
begin
  Result := TBrowseClass.New.Cidade;
end;

procedure TControllerCadCidade.SetDefaultValues;
begin
  try
    if not TControllerCadComum.New.InEditMode(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('INATIVO').AsString := 'N';
    end;
  except
    on e:Exception do MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

procedure TControllerCadCidade.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('ID_ESTADO').OnChange := IdEstadoChange;
    end;
  except
    on e:Exception do MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

procedure TControllerCadCidade.SetNomeCompleto;
begin
  with FDataSet do
  begin
    FieldByName('NOME_COMPLETO').AsString := FieldByName('NOME').AsString +GetEstadoPais;
  end;
end;

end.
