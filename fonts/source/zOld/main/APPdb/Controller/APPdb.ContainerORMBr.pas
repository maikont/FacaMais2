unit APPdb.ContainerORMBr;

interface

uses
  /// ormbr
  dbebr.factory.interfaces,
  ormbr.session.dataset,
  ormbr.container.dataset,
  {$IFDEF FireDAC}
  /// FireDAC
  FireDAC.Comp.Client,
  ormbr.dataset.fdmemtable,
  {$ELSE IFDEF Zeos}
  /// ClientDataSet
  Datasnap.DBClient,
  ormbr.dataset.clientdataset,
  {$ENDIF}
  Data.DB,
  System.SysUtils;

type
  TContainerORMBr<M: class, constructor> = class(TContainerDataSet<M>)
  private
  {$IFDEF FireDAC}
    procedure FireDACComp(AConnection: IDBConnection; ADataSet: TDataSet; APageSize: Integer; AMasterObject: TObject);
  {$ELSE IFDEF Zeos}
    procedure ZeosComp(AConnection: IDBConnection; ADataSet: TDataSet; APageSize: Integer; AMasterObject: TObject);
  {$ENDIF}
  public
    constructor Create(AConnection: IDBConnection; ADataSet: TDataSet; APageSize: Integer; AMasterObject: TObject); overload;
    constructor Create(AConnection: IDBConnection; ADataSet: TDataSet; APageSize: Integer); overload;
    constructor Create(AConnection: IDBConnection; ADataSet: TDataSet; AMasterObject: TObject); overload;
    constructor Create(AConnection: IDBConnection; ADataSet: TDataSet); overload;
    destructor Destroy; override;
  end;

implementation

{ TClass }

{ TContainerORMBr<M> }

constructor TContainerORMBr<M>.Create(AConnection: IDBConnection;
  ADataSet: TDataSet; APageSize: Integer; AMasterObject: TObject);
begin
  {$IFDEF FireDAC}
    FireDACComp(AConnection, ADataSet, APageSize, AMasterObject);
  {$ELSE IFDEF Zeos}
    ZeosComp(AConnection, ADataSet, APageSize, AMasterObject);
  {$ENDIF}
end;

constructor TContainerORMBr<M>.Create(AConnection: IDBConnection;
  ADataSet: TDataSet; APageSize: Integer);
begin
  Create(AConnection, ADataSet, APageSize, nil);
end;

constructor TContainerORMBr<M>.Create(AConnection: IDBConnection;
  ADataSet: TDataSet);
begin
  Create(AConnection, ADataSet, -1, nil);
end;

constructor TContainerORMBr<M>.Create(AConnection: IDBConnection;
  ADataSet: TDataSet; AMasterObject: TObject);
begin
  Create(AConnection, ADataSet, -1, AMasterObject);
end;

destructor TContainerORMBr<M>.Destroy;
begin
  FDataSetAdapter.Free;
  inherited;
end;

{$IFDEF FireDAC}
procedure TContainerORMBr<M>.FireDACComp(AConnection: IDBConnection;
  ADataSet: TDataSet; APageSize: Integer; AMasterObject: TObject);
begin
  if ADataSet is TFDMemTable then
    FDataSetAdapter := TFDMemTableAdapter<M>.Create(AConnection, ADataSet, APageSize, AMasterObject)
  else
    raise Exception.Create('Is not TFDMemTable type');
end;
  {$ELSE IFDEF Zeos}
procedure TContainerORMBr<M>.ZeosComp(AConnection: IDBConnection;
  ADataSet: TDataSet; APageSize: Integer; AMasterObject: TObject);
begin
  if ADataSet is TClientDataSet then
    FDataSetAdapter := TClientDataSetAdapter<M>.Create(AConnection, ADataSet, APageSize, AMasterObject)
  else
    raise Exception.Create('Is not TClientDataSet type');
end;
{$ENDIF}

end.
