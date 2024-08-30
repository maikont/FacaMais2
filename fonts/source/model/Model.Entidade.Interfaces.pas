unit Model.Entidade.Interfaces;

interface

uses
  Data.DB;

type
  iModelEntidade = interface
  ['{8F7433CA-3CAC-48BA-8376-F84054F5A29D}']
    function ApplyUpdates(MaxErros: Integer=0; CommitAfterUpdate: Boolean=True): Boolean;
    function DataSet: TDataSet;
    function Field_DisplayFormat(AColumnName: string): string;
    function Field_ID: string;
    function Field_MaskEdit(AColumnName: string): string;
    function Field_Name: string;
    function SetValueId(AValueId: string): Boolean;
    function Table_Name: string;
    procedure Append;
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Edit;
    procedure Open(AValue: string='');
    procedure OpenWhere(const AWhere: string; const AOrderBy: string='');
  end;

implementation

end.
