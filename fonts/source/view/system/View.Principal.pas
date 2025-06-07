{<summary>
  Resoluções para tamanhos de monitores:
  <15'6 polegadas> PADRÃO DO SISTEMA
    Formulário principal.
      Width:  1382
      Heigth:  736
    Formulário de menu (exibido no container menu).
      Width:  1360
      Heigth:  621
    Formulário de lista e cadastro (exibido no container principal).
      Width:  1360
      Heigth:  621
  </15'6 polegadas>
</summary>}

unit View.Principal;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  ChromeTabs,
  ChromeTabsClasses,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.AppEvnts,
  Vcl.Buttons,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Imaging.pngimage,
  Vcl.ImgList,
  Vcl.Menus,
  Vcl.StdCtrls,
  Vcl.WinXPanels,
  View.Base;

type
  TViewMain = class(TViewBase)
    ApplicationEvents: TApplicationEvents;
    buttonSetting: TSpeedButton;
    cardpanelPrincipal: TCardPanel;
    cardSistema: TCard;
    imageMenu: TImage;
    labelConexao: TLabel;
    labelTitle: TLabel;
    labelUsuario: TLabel;
    labelVersao: TLabel;
    menuConfig: TPopupMenu;
    mitemInspecionarSQL: TMenuItem;
    panelSistema: TPanel;
    panelToolbar: TPanel;
    panelToolBarTab: TPanel;
    tabPrincipal: TChromeTabs;
    procedure ApplicationEventsModalBegin(Sender: TObject);
    procedure ApplicationEventsModalEnd(Sender: TObject);
    procedure buttonSettingClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure mitemInspecionarSQLClick(Sender: TObject);
    procedure tabPrincipalActiveTabChanged(Sender: TObject; ATab: TChromeTab);
    procedure tabPrincipalButtonCloseTabClick(Sender: TObject; ATab: TChromeTab; var Close: Boolean);
  private
    { Private declarations }
    function ExitSistem: Boolean;
    procedure ApplicationRun;
    procedure ConfigViewMain;
    procedure CreateDataModule;
    procedure CreateViewFundo;
    procedure CreateViewMenu;
    procedure FundoShow;
    procedure FundoHide;
  public
    { Public declarations }
  end;

var
  ViewMain: TViewMain;

implementation

uses
  Model.Connection,
  Unitool.Base,
  Unitool.Base.Router,
  Unitool.Base.Types,
  Helper,
  View.Fundo,
  View.Menu;

{$R *.dfm}

{ TViewMain }

procedure TViewMain.ApplicationEventsModalBegin(Sender: TObject);
begin
  FundoShow;
end;

procedure TViewMain.ApplicationEventsModalEnd(Sender: TObject);
begin
  FundoHide;
end;

procedure TViewMain.ApplicationRun;
begin
  CreateDataModule;
  CreateViewFundo;
  ConfigViewMain;
  CreateViewMenu;
end;

procedure TViewMain.buttonSettingClick(Sender: TObject);
begin
  UComponent.PopupMenu(menuConfig).Open(buttonSetting, ppDownLeft);
end;

procedure TViewMain.ConfigViewMain;
begin
  Screen.Cursor := crHourGlass;
  { configurar estado da janela do formulario principal }
  Self.WindowState := wsMaximized;
  { escreve as informacoes do sistema e de conexao ativa }
  labelVersao.Caption := Concat('v.', SystemVersion);
  labelConexao.Caption := Concat('Conexão: ', modelConnection.FDataBaseName);
  labelUsuario.Caption := Concat('Usuário: ', modelConnection.FUserName);
  { altera a cor das legendas ao depender do status da conexao }
  { define a cor para conexao inativa }
  labelConexao.Font.Color := $009797FF;
  labelUsuario.Font.Color := $009797FF;
  if modelConnection.FConnected then
  begin
    { define a cor para conexao ativa }
    labelConexao.Font.Color := clLime;
    labelUsuario.Font.Color := clLime;
  end;
  labelUsuario.Visible := (labelUsuario.Caption <> 'Usuário: ');
  Screen.Cursor := crDefault;
end;

procedure TViewMain.CreateDataModule;
begin
  modelConnection := TmodelConnection.Create(Self);
end;

procedure TViewMain.CreateViewFundo;
begin
  if not Assigned(ViewFundo) then
    ViewFundo := TViewFundo.Create(Application);
end;

procedure TViewMain.CreateViewMenu;
begin
  UComponent.Form.FormDock(TViewMenu, tabPrincipal, cardpanelPrincipal, True);
end;

function TViewMain.ExitSistem: Boolean;
begin
  Result := HMessage.Dialog('Fechar sistema', 'Você deseja realmente fechar o sistema?');
end;

procedure TViewMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Assigned(ViewFundo) then
    FreeAndNil(ViewFundo);
  if Assigned(modelConnection) then
    FreeAndNil(modelConnection);
  Application.Terminate;
end;

procedure TViewMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := ExitSistem;
  inherited;
end;

procedure TViewMain.FormShow(Sender: TObject);
begin
  ApplicationRun;
end;

procedure TViewMain.FundoHide;
begin
  if Assigned(ViewFundo) then
    ViewFundo.Hide;
end;

procedure TViewMain.FundoShow;
begin
  if Assigned(ViewFundo) then
    ViewFundo.Show;
end;

procedure TViewMain.mitemInspecionarSQLClick(Sender: TObject);
begin
  inherited;
  mitemInspecionarSQL.Checked := not mitemInspecionarSQL.Checked;
  modelConnection.FSQLMonitor := mitemInspecionarSQL.Checked;
end;

procedure TViewMain.tabPrincipalActiveTabChanged(Sender: TObject; ATab: TChromeTab);
begin
  UComponent.Event.OnActiveTabChanged(cardpanelPrincipal, ATab);
end;

procedure TViewMain.tabPrincipalButtonCloseTabClick(Sender: TObject; ATab: TChromeTab; var Close: Boolean);
begin
  Close := HCanCloseForm(ATab.Caption, ATab.Tag);
  if Close then
  begin
    UComponent.Event.OnButtonCloseTabClick(cardpanelPrincipal, ATab);
  end;
end;

end.

