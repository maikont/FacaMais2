unit Controller.Cad.Comum.KeyDown;

interface

uses
  System.Classes,
  Tools4D.Types;

type
  iControllerCadKeyDown = interface
  ['{CD8E163F-E554-45D9-ABBC-F227EB108DC3}']
    function OnKeyDown: Boolean;
  end;

  TControllerCadComumKeyDown = class(TInterfacedObject, iControllerCadKeyDown)
  private
  { Private declarations }
    FSender: TComponent;
    FReturned: TComponent;
    FKey: Word;
    FShift: TShiftState;
    FActionState: TActionState;
    //  Metodos de classe:--------------------------------------------------------
    function Browse: Boolean;
    function OpenCad(AActionState: TActionState): Boolean;
    function CanOpenCad(AActionState: TActionState): Boolean;
  public
  { Public declarations }
    constructor Create(ASender, AReturned: TObject; var AKey: Word; AShift: TShiftState);
    destructor Destroy; override;
    class function New(ASender: TObject; var AKey: Word; AShift: TShiftState): iControllerCadKeyDown; overload;
    class function New(ASender, AReturned: TObject; var AKey: Word; AShift: TShiftState): iControllerCadKeyDown; overload;
  { declarations of iControllerCadKeyDown }
    function OnKeyDown: Boolean;
  protected
  { Protected declarations }
  end;

const _ComponentName: array[0..3] of string = (
  'ID_EMPRESA_GRUPO',
  'ID_CIDADE',
  'ID_ESTADO',
  'ID_PAIS');

implementation

uses
  // Winapi
  Winapi.Windows,
  //
  System.MyUtils,
  System.StrUtils,
  Tools4D,
  View.Base.DB.Cad,
  View.CadTab.EmpresaGrupo,
  Vcl.Forms;

{ TControllerCadComumKeyDown }

function TControllerCadComumKeyDown.Browse: Boolean;
begin
  case IndexStr(ExtractName(FSender),_ComponentName) of
    0: Result := MyDialog(FSender,FReturned,FKey).EmpresaGrupo;
//    1: Result := Cidade;
//    2: Result := Estado;
//    3: Result := Pais;
  end;
end;

function TControllerCadComumKeyDown.OpenCad(AActionState: TActionState): Boolean;
begin
  Result := False;
  if not CanOpenCad(AActionState) then
    Exit;
  case IndexStr(ExtractName(FSender),_ComponentName) of
    0: Result:= TViewCadTabEmpresaGrupo.New(Application,AActionState).OpenCad(FSender);
//    1: Result := Cidade;
//    2: Result := Estado;
//    3: Result := Pais;
  end;
end;

function TControllerCadComumKeyDown.CanOpenCad(
  AActionState: TActionState): Boolean;
begin
  FActionState := AActionState;
  Result := ((FActionState in [asEdit,asInsert])) or ((FActionState = asEdit) and (ReadValue(FSender) <> ''));
end;

constructor TControllerCadComumKeyDown.Create(ASender, AReturned: TObject; var AKey: Word; AShift: TShiftState);
begin
  FSender := TComponent(ASender);
  FReturned := TComponent(AReturned);
  FKey := AKey;
  FShift := AShift;
end;

destructor TControllerCadComumKeyDown.Destroy;
begin

  inherited;
end;

function TControllerCadComumKeyDown.OnKeyDown: Boolean;
begin
  Result := False;
  case FKey of
    VK_F9 : Result := Browse;
    VK_F11: Result := OpenCad(asInsert);
    VK_F12: Result := OpenCad(asEdit);
  end;
end;

class function TControllerCadComumKeyDown.New(ASender, AReturned: TObject;
  var AKey: Word; AShift: TShiftState): iControllerCadKeyDown;
begin
  Result := Self.Create(ASender,AReturned,AKey,AShift);
end;

class function TControllerCadComumKeyDown.New(ASender: TObject; var AKey: Word; AShift: TShiftState): iControllerCadKeyDown;
begin
  Result := New(ASender,nil,AKey,AShift);
end;

end.
