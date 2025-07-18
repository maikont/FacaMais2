unit Controller.Cad.RegiaoMicroregiao;

interface

uses
  Controller.Interfaces,
  Data.DB,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  TControllerCadRegiaoMicroregiao= class(TInterfacedObject, iControllerCad)
  private
  { Private declarations }
    FDataSet: TDataSet;
  public
  { Public declarations }
    constructor Create(ADataSet: TDataSet);
    //destructor Destroy; override;
    class function New(ADataSet: TDataSet) : iControllerCad;
  { declarations of iControllerCad }
    function USBrowser: TUSBrowser;
    procedure LoadValues(AView: TForm);
    procedure SetDefaultValues;
    procedure SetFieldEvents;
  end;

implementation

uses
  Controller.Cad.Comum,
  Helper,
  Helper.Browser.Classes,
  System.SysUtils,
  Unitool.Base;

{ TControllerCadCidade }

constructor TControllerCadRegiaoMicroregiao.Create(ADataSet: TDataSet);
begin
  FDataSet := ADataSet;
end;

procedure TControllerCadRegiaoMicroregiao.LoadValues(AView: TForm);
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

class function TControllerCadRegiaoMicroregiao.New(ADataSet: TDataSet) : iControllerCad;
begin
  Result := Self.Create(ADataSet);
end;

function TControllerCadRegiaoMicroregiao.USBrowser: TUSBrowser;
begin
//todo: Implementar classe TUSBrowser RegiaoMicroregiao;
//  Result := TBrowseClass.New.RegiaoMicroregiao;
end;

procedure TControllerCadRegiaoMicroregiao.SetDefaultValues;
begin
  try
    if not TControllerCadComum.New.InEditMode(FDataSet) then
      Exit;
    with FDataSet do
    begin
      FieldByName('INATIVO').AsString := 'N';
    end;
  except
    on e:Exception do HMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

procedure TControllerCadRegiaoMicroregiao.SetFieldEvents;
begin
  try
    if not Assigned(FDataSet) then
      Exit;
    with FDataSet do
    begin

    end;
  except
    on e:Exception do HMessage.Exception(e,Self.UnitName,'SetFieldEvents');
  end;
end;

end.
