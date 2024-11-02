unit Controller.Base.Browser;

interface

uses
  Vcl.DBGrids;

type
  iControllerViewBrowser = interface
  ['{C713C03C-8383-42AF-9757-E5F5FDCC3295}']
    procedure ConfigColumnsTitle(AGrid: TDBGrid; AFieldName: string);
    procedure ConfigColumnsWidth(AGrid: TDBGrid; AFormWidth: Integer);
  end;

  TControllerViewBrowser = class(TInterfacedObject, iControllerViewBrowser)
  private
  { Private declarations }
  public
  { Public declarations }
    constructor Create;
    destructor Destroy; override;
    class function New : iControllerViewBrowser;
  { declarations of iControllerViewBrowser }
    procedure ConfigColumnsTitle(AGrid: TDBGrid; AFieldName: string);
    procedure ConfigColumnsWidth(AGrid: TDBGrid; AFormWidth: Integer);
  protected
  { Protected declarations }
  end;

implementation

uses
  Tools4d.Router,
  System.Classes,
  Vcl.Graphics;

{ TControllerViewBrowser }

procedure TControllerViewBrowser.ConfigColumnsTitle(AGrid: TDBGrid;
  AFieldName: string);
begin
  for var i := 0 to Pred(AGrid.Columns.Count) do
    with AGrid.Columns.Items[i] do
    begin
      if FieldName = AFieldName then
        with Title do
        begin
          Font.Color := clWindowText;
          Font.Style := [fsBold];
        end
      else
        with Title do
        begin
          Font.Color := $003F3838;
          Font.Style := [];
        end;
    end;
end;

procedure TControllerViewBrowser.ConfigColumnsWidth(AGrid: TDBGrid; AFormWidth: Integer);
begin
  if AGrid.Columns.Count = 0 then
    Exit;
  var LCount := 0;
  var LColWidth := 0;
  // conta as colunas que devem ser dimensionadas.
  for var i := 0 to Pred(AGrid.Columns.Count) do
    with AGrid.Columns.Items[i] do
    begin
      LColWidth := (LColWidth + Width);
      if Width = 0 then
        Inc(LCount);
    end;
  if LCount = 0 then
    Exit;
  // calcula a largura sobrante do formulário e define a largura de cada coluna
  // que foi definida com largura zero.
  LColWidth := Formatar.RoundValue((AFormWidth - LColWidth)/LCount);
  // define a largura calcula nas colunas que estão zeradas.
  for var i := 0 to Pred(AGrid.Columns.Count) do
    with AGrid.Columns.Items[i] do
    begin
      if Width = 0 then
        Width := LColWidth;
    end;
end;

constructor TControllerViewBrowser.Create;
begin

end;

destructor TControllerViewBrowser.Destroy;
begin

  inherited;
end;

class function TControllerViewBrowser.New: iControllerViewBrowser;
begin
  Result := Self.Create;
end;

end.
