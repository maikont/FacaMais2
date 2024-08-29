unit Controller.Interfaces;

interface

uses
  Data.DB;

type
  iControllerEntidade = interface
  ['{41D70D00-2806-4838-8C1F-787984E75735}']
    function ApplyUpdates(AValueID: string; AAutoGenerateID: Boolean=False): Boolean;
    function Open(AValue: string = ''): Boolean;
    function OpenWhere(const AWhere: string; const AOrderBy: string = ''): Boolean;
    procedure Append;
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Edit;
  end;

  iControllerForm = interface
  ['{651773CF-DF86-4E6D-9785-4CF4F03048C5}']
    function LoadValues: iControllerForm;
    procedure SetFieldEvents;
  end;

implementation

end.
