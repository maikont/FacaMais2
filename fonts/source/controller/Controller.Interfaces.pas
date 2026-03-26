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
    function ColumnDisplayFormat(AColumnName: string): string;
    function ColumnID: string;
    function ColumnMaskEdit(AColumnName: string): string;
    function ColumnNAME: string;
    function Delete: Boolean;
    function Edit: Boolean;
    function FieldID: TField;
    function FieldNAME: TField;
    function GenID: string;
    function NextID: string;
    function Open(AValue: string=''): Boolean;
    function OpenWhere(const AWhere: string; const AOrderBy: string=''): Boolean;
    function TableNAME: string;
  end;

  iControllerCad = interface
  ['{651773CF-DF86-4E6D-9785-4CF4F03048C5}']
    function Browser: TUSBrowser;
    procedure LoadValues(AView: TForm);
    procedure SetDefaultValues;
    procedure SetFieldEvents;
  end;

implementation

end.
