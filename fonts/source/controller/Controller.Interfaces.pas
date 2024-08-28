unit Controller.Interfaces;

interface

uses
  Tools4D.Types, Data.DB;

type
  iControllerEntidade = interface
  ['{41D70D00-2806-4838-8C1F-787984E75735}']
    function ApplyUpdates: Boolean;
    procedure Append;
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Edit;
    procedure Open(AValue: string = '');
    procedure OpenWhere(const AWhere: string; const AOrderBy: string = '');
  end;

  iControllerForm = interface
  ['{651773CF-DF86-4E6D-9785-4CF4F03048C5}']
    function LoadValues: iControllerForm;
    procedure SetFieldEvents;
  end;

implementation

end.
