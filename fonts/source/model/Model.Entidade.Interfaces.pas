unit Model.Entidade.Interfaces;

interface

uses
  dbebr.factory.interfaces;

type
  iModelEntidade = interface
  ['{8F7433CA-3CAC-48BA-8376-F84054F5A29D}']
    procedure Append;
    procedure ApplyUpdates(MaxErros: Integer = 0);
    procedure Cancel;
    procedure Close;
    procedure Delete;
    procedure Open(AValue: string = '');
  end;

implementation

end.
