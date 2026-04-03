unit View.Menu;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  System.Actions,
  System.Classes,
  System.ImageList,
  System.StrUtils,
  System.SysUtils,
  System.Variants,
  Vcl.ActnList,
  Vcl.Buttons,
  Vcl.CategoryButtons,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Imaging.pngimage,
  Vcl.ImgList,
  Vcl.Menus,
  Vcl.StdCtrls,
  Vcl.WinXPanels;

type
  TViewMenu = class(TForm)
    act01Cadastro: TAction;
    act02Administrativo: TAction;
    act03Financeiro: TAction;
    act04Comercial: TAction;
    act05Estoque: TAction;
    act06Fabrica: TAction;
    act99Configuracoes: TAction;
    actCadPessoa: TAction;
    actTabCidade: TAction;
    actTabContinente: TAction;
    actCadEmpresa: TAction;
    actCadEmpresaGrupo: TAction;
    actTabEstado: TAction;
    actTabMicrorregiao: TAction;
    actTabPais: TAction;
    actTabRegiao: TAction;
    actTabSubContinente: TAction;
    actPcpGeraLote: TAction;
    actionMappingForm: TActionList;
    actionMenu: TActionList;
    actMappingForm: TAction;
    actMenu: TAction;
    BalloonHint: TBalloonHint;
    cardBase: TCard;
    cardCadastro: TCard;
    cardCadastros: TCard;
    cardFabrica: TCard;
    cardFabricaPCP: TCard;
    cardMenu: TCard;
    cardpanelBase: TCardPanel;
    cardpanelCadastro: TCardPanel;
    cardpanelFabrica: TCardPanel;
    cardpanelMenu: TCardPanel;
    cardSubMenu: TCard;
    cardTabelas: TCard;
    imageHint: TImageList;
    imagelistMenu: TImageList;
    imageMenu: TImage;
    labelCadastroCadRelat: TLabel;
    labelCadastroTabRelat: TLabel;
    labelFabricaPcpRelat: TLabel;
    labelMenu: TLabel;
    labelSubMenuRelat: TLabel;
    lineCadastro: TPanel;
    lineFabrica: TPanel;
    lineSubMenu: TPanel;
    menuCadastro: TCategoryButtons;
    menuCadastroCadItem: TCategoryButtons;
    menuCadastroCadRelat: TCategoryButtons;
    menuCadastroTabItem: TCategoryButtons;
    menuCadastroTabRelat: TCategoryButtons;
    menuFabrica: TCategoryButtons;
    menuFabricaPcp: TCategoryButtons;
    menuFabricaPcpRelat: TCategoryButtons;
    menuItem: TCategoryButtons;
    menuPrincipal: TCategoryButtons;
    menuSubMenu: TCategoryButtons;
    menuSubMenuRelat: TCategoryButtons;
    panelCadastroCadRelat: TPanel;
    panelCadastroTabRelat: TPanel;
    panelcatrelSubMenu: TPanel;
    panelFabricaPcpRelat: TPanel;
    panelMenu: TPanel;
    panelmenuCadastro: TPanel;
    panelmenuFabrica: TPanel;
    panelmenuSubMenu: TPanel;
    actTabCondPag: TAction;
    actCadPessoaCliente: TAction;
    actCadPessoaFornecedor: TAction;
    actCadPessoaTransportadora: TAction;
    actCadPessoaRepresentante: TAction;
    actCadPessoaColaborador: TAction;
    procedure actMappingFormExecute(Sender: TObject);
    procedure actMenuExecute(Sender: TObject);
    procedure cardpanelMenuCardChange(Sender: TObject; PrevCard, NextCard: TCard);
    procedure menuSubMenuButtonClicked(Sender: TObject; const Button: TButtonItem);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure ConfigMenu;
    procedure MappingForm(AFormName: string);
    procedure OnChangeMenu(AMenu: string);
  public
    { Public declarations }
  end;

var
  ViewMenu: TViewMenu;

implementation

uses
  App.Manager,
  Unitool.Base.Router,
  View.Principal;

{$R *.dfm}

procedure TViewMenu.actMenuExecute(Sender: TObject);
//var
//  LCaption: string;
begin
  Manager.CardChange(cardpanelMenu,TAction(Sender).Name);
//  LCaption := Manager.MappingName(TAction(Sender).Name);
//  UComponent.CardPanel(cardpanelMenu).CardChange(Concat('card',LCaption));
end;

procedure TViewMenu.actMappingFormExecute(Sender: TObject);
begin
  MappingForm(StringReplace(TAction(Sender).Name,'act','TView',[rfReplaceAll]));
end;

procedure TViewMenu.cardpanelMenuCardChange(Sender: TObject; PrevCard,
  NextCard: TCard);
begin
  OnChangeMenu(NextCard.Caption);
end;

procedure TViewMenu.menuSubMenuButtonClicked(Sender: TObject;
  const Button: TButtonItem);
var
  LCardName: string;
  LCardPanel: TCardPanel;
begin
  LCardName := Manager.MappingName(TCategoryButtons(Sender).Name);
  LCardPanel := TCardPanel(FindComponent(Concat('cardpanel',LCardName)));
  UComponent.CardPanel(LCardPanel).CardChange(Button.Index);
end;

procedure TViewMenu.ConfigMenu;
var
  i: Integer;
  j: Integer;
  LCardPanel: TComponent;
begin
  ///  Quando o formulário for aberto, exibe o card Menu do menu principal.
  cardpanelMenu.ActiveCardIndex := cardMenu.CardIndex;
  ///  Define, para cada submenu, o card com Index 0 como o primeiro a ser exibido.
  ///  Esta acao foi implementada para que, na primeira vez que o usúario acessar um Menu,
  ///  o submenu em exibicao esteja em acordo com o cabecalho da pagina.
  for i := 0 to cardpanelMenu.CardCount - 1 do
  begin
    for j := 0 to Pred(cardpanelMenu.Cards[i].ControlCount) do
    begin
      LCardPanel := cardpanelMenu.Cards[i].Controls[j];
      if LCardPanel.ClassType = TCardPanel then
        TCardPanel(cardpanelMenu.Cards[i].Controls[j]).ActiveCardIndex := 0;
    end;
  end;
end;

procedure TViewMenu.FormShow(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  ConfigMenu;
  Screen.Cursor := crDefault;
end;

procedure TViewMenu.MappingForm(AFormName: string);
begin
  UComponent.Form.FormDock(AFormName,ViewMain.tabPrincipal,ViewMain.cardpanelPrincipal,Self);
end;

procedure TViewMenu.OnChangeMenu(AMenu: string);
var
  LCatMenu: TCategoryButtons;
begin
  LCatMenu := TCategoryButtons(FindComponent(Concat('menu',AMenu)));
  if LCatMenu = nil then
    Exit;
  if LCatMenu.SelectedItem = nil then
    LCatMenu.SelectedItem := LCatMenu.Categories.Items[0];
end;

end.
