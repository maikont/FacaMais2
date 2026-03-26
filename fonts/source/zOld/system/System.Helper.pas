unit System.Helper;

interface

uses
  Data.DB,
  System.Classes;

  function HCanCloseForm(ACaption: string; ATag: Integer=0): Boolean;
  function HFactoryQuery: TDataSet;
  function HMappingName(ACaption: string): string;
  function HDialog(AComponent_CODE,AComponent_DESCRIPTION: TComponent; AKey: Word): Boolean;

implementation

uses
  System.SysUtils;

end.
