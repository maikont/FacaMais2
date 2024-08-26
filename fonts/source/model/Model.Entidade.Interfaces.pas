unit Model.Entidade.Interfaces;

interface

uses
  Data.DB;

type
  iModelEntidade = interface
  ['{8F7433CA-3CAC-48BA-8376-F84054F5A29D}']
    function DataSet: TDataSet;
    function Field_ID: string;
    function Field_Name: string;
    function TableName: string;
    procedure Append;
    procedure ApplyUpdates(MaxErros: Integer = 0);
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Open(AValue: string = '');
    procedure OpenWhere(const AWhere: string; const AOrderBy: string = '');
  end;

implementation

end.
