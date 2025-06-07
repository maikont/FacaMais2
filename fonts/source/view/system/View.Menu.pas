unit View.Menu;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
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
    actCadCadPessoa: TAction;
    actCadTabCidade: TAction;
    actCadTabContinente: TAction;
    actCadTabEmpresa: TAction;
    actCadTabEmpresaGrupo: TAction;
    actCadTabEstado: TAction;
    actCadTabMicrorregiao: TAction;
    actCadTabPais: TAction;
    actCadTabRegiao: TAction;
    actCadTabSubContinente: TAction;
    actFabPCPGeraLote: TAction;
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
    catbutMenu: TCategoryButtons;
    catmenuBase: TCategoryButtons;
    catmenuCadastro: TCategoryButtons;
    catmenuCadastroCadastros: TCategoryButtons;
    catmenuCadastroTabelas: TCategoryButtons;
    catmenuFabrica: TCategoryButtons;
    catmenuFabricaPCP: TCategoryButtons;
    catmenurelCadastroCadastros: TCategoryButtons;
    catmenurelCadastroTabelas: TCategoryButtons;
    catmenuRelFabricaPCP: TCategoryButtons;
    catmenurelSubMenu: TCategoryButtons;
    catmenuSubMenu: TCategoryButtons;
    ImageHint: TImageList;
    imagelistMenu: TImageList;
    imageMenu: TImage;
    labelMenu: TLabel;
    labelrelCadastroCadastros: TLabel;
    labelrelCadastroTabelas: TLabel;
    labelRelFabricaPCP: TLabel;
    labelrelSubMenu: TLabel;
    panelcatrelCadastroCadastros: TPanel;
    panelcatrelCadastroTabelas: TPanel;
    panelCatRelFabricaPCP: TPanel;
    panelcatrelSubMenu: TPanel;
    panelMenu: TPanel;
    panelmenuCadastro: TPanel;
    panelmenuFab: TPanel;
    panelmenulineBase: TPanel;
    panelmenulineCadastro: TPanel;
    panelmenulineFabrica: TPanel;
    panelmenuSubMenu: TPanel;
    procedure actMappingFormExecute(Sender: TObject);
    procedure actMenuExecute(Sender: TObject);
    procedure cardpanelMenuCardChange(Sender: TObject; PrevCard, NextCard: TCard);
    procedure catmenuBaseButtonClicked(Sender: TObject; const Button: TButtonItem);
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
  Helper,
  Unitool.Base.Router,
  View.Principal;

{$R *.dfm}

procedure TViewMenu.actMenuExecute(Sender: TObject);
var
  LCaption: string;
begin
  LCaption := HMappingName(TAction(Sender).Name);
  UComponent.CardPanel(cardpanelMenu).CardChange(Concat('card',LCaption));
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

procedure TViewMenu.catmenuBaseButtonClicked(Sender: TObject;
  const Button: TButtonItem);
var
  LCardName: string;
  LCardPanel: TCardPanel;
begin
  LCardName := HMappingName(TCategoryButtons(Sender).Name);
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
  LCatMenu := TCategoryButtons(FindComponent(Concat('catmenu',AMenu)));
  if LCatMenu = nil then
    Exit;
  if LCatMenu.SelectedItem = nil then
    LCatMenu.SelectedItem := LCatMenu.Categories.Items[0];
end;

end.
