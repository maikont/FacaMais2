unit Controller.Cad.Pais;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Search.Classes,
  Vcl.Forms;

type
  TControllerCadPais= class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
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
  Tools4D;

{ TControllerCadCidade }

constructor TControllerCadPais.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

destructor TControllerCadPais.Destroy;
begin

  inherited;
end;

procedure TControllerCadPais.LoadValues(AView: TForm);
begin
  with FDataSet do
  begin
    if RecordCount > 0 then
    begin

    end
    else
    begin

    end;
  end;
end;

class function TControllerCadPais.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadPais.SBrowse: TSBrowse;
begin
  Result := TBrowseClass.New.Cidade;
end;

procedure TControllerCadPais.SetDefaultValues;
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

procedure TControllerCadPais.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin

    end;
  except
    on e:Exception do MyMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

end.
