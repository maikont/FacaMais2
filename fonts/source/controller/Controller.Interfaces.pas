unit Controller.Interfaces;

interface

uses
  Data.DB,
  Unitool.Base.Types,
  Unitool.Search.Classes,
  Vcl.Forms;

type
  iControllerEntidade = interface
  ['{41D70D00-2806-4838-8C1F-787984E75735}']
    function Append: Boolean;
    function ApplyUpdates(AValue_ID: string; AActionState: TActionState; AAutoGenerateID: Boolean=False): Boolean;
    function Cancel: Boolean;
    function Close: Boolean;
    function Column_DisplayFormat(AColumnName: string): string;
    function Column_ID: string;
    function Column_MaskEdit(AColumnName: string): string;
    function Column_NAME: string;
    function Delete: Boolean;
    function Edit: Boolean;
    function Field_ID: TField;
    function Field_NAME: TField;
    function Gen_ID: string;
    function Next_ID: string;
    function Open(AValue: string = ''): Boolean;
    function OpenWhere(const AWhere: string; const AOrderBy: string = ''): Boolean;
    function Table_NAME: string;
  end;

  iControllerCad = interface
  ['{651773CF-DF86-4E6D-9785-4CF4F03048C5}']
    function USBrowser: TUSBrowser;
    procedure LoadValues(AView: TForm);
    procedure SetDefaultValues;
    procedure SetFieldEvents;
  end;

implementation

end.
