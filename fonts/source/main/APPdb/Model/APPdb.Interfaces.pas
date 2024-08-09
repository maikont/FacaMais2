unit APPdb.Interfaces;

interface

uses
  System.Classes;

type
  iConnectionParam = interface;

  iConnection = interface
    ['{3492490A-6080-4DFD-BC35-33F117FD305E}']
    function Connect : iConnection; overload;
    function Connect(const AConnected : Boolean) : iConnection; overload;
    function Param : iConnectionParam;
    function Component : TComponent;
  end;

  iConnectionParam = interface
    ['{4A7B043D-7E1A-4B44-990D-1A7C28B5A119}']
    function DataBase(Value : string) : iConnectionParam;
    function DriverID(Value : string) : iConnectionParam;
    function UserName(Value : string) : iConnectionParam;
    function Password(Value : string) : iConnectionParam;
    function DLL(Value : string) : iConnectionParam;
    function SQLDialect(Value : string) : iConnectionParam;
    function Server(Value : string) : iConnectionParam;
    function Port(Value : string) : iConnectionParam;
    function EndParamentros : iConnection;
  end;

  iDataSet = interface
    ['{332A53D5-DF88-4FB9-987B-EAB700A3D9A3}']
    function Query(Connection : TComponent) : TComponent;
    function Table : TComponent;
    function MemTable : TComponent;
  end;

implementation

end.
