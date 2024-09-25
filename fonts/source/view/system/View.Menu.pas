unit View.Menu;

interface

uses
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
  Vcl.StdCtrls,
  Vcl.WinXPanels,
  Winapi.Messages,
  Winapi.Windows, Vcl.Menus;

type
  TViewMenu = class(TForm)
    act01Cadastro: TAction;
    act02Administrativo: TAction;
    act03Financeiro: TAction;
    act04Comercial: TAction;
    act05Estoque: TAction;
    act06Fabrica: TAction;
    act99Configuracoes: TAction;
    actMenu: TAction;
    actFabPCPGeraLote: TAction;
    actionMappingForm: TActionList;
    actionMenu: TActionList;
    actMappingForm: TAction;
    BalloonHint: TBalloonHint;
    cardCadastro: TCard;
    cardFabrica: TCard;
    cardFabricaPCP: TCard;
    cardMenu: TCard;
    cardpanelCadastro: TCardPanel;
    cardpanelFabrica: TCardPanel;
    cardpanelMenu: TCardPanel;
    cardCadastros: TCard;
    catbutMenu: TCategoryButtons;
    catmenuCadastro: TCategoryButtons;
    catmenuCadastroCadastros: TCategoryButtons;
    catmenuFabrica: TCategoryButtons;
    catmenuFabricaPCP: TCategoryButtons;
    catmenurelCadastroCadastros: TCategoryButtons;
    catmenuRelFabricaPCP: TCategoryButtons;
    ImageHint: TImageList;
    imagelistMenu: TImageList;
    imageMenu: TImage;
    labelMenu: TLabel;
    labelrelCadastroCadastros: TLabel;
    labelRelFabricaPCP: TLabel;
    panelcatrelCadastroCadastros: TPanel;
    panelCatRelFabricaPCP: TPanel;
    panelMenu: TPanel;
    panelmenuCadastro: TPanel;
    panelmenuFab: TPanel;
    panelmenulineCadastro: TPanel;
    panelmenulineFabrica: TPanel;
    actCadCadPessoa: TAction;
    cardTabelas: TCard;
    panelcatrelCadastroTabelas: TPanel;
    labelrelCadastroTabelas: TLabel;
    catmenurelCadastroTabelas: TCategoryButtons;
    catmenuCadastroTabelas: TCategoryButtons;
    actCadTabEmpresaGrupo: TAction;
    actCadTabEmpresa: TAction;
    actCadTabPais: TAction;
    actCadTabRegiao: TAction;
    actCadTabMicrorregiao: TAction;
    actCadTabEstado: TAction;
    actCadTabCidade: TAction;
    actCadTabContinente: TAction;
    actCadTabSubContinente: TAction;
    cardBase: TCard;
    cardpanelBase: TCardPanel;
    cardSubMenu: TCard;
    catmenuSubMenu: TCategoryButtons;
    panelcatrelSubMenu: TPanel;
    labelrelSubMenu: TLabel;
    catmenurelSubMenu: TCategoryButtons;
    panelmenuSubMenu: TPanel;
    panelmenulineBase: TPanel;
    catmenuBase: TCategoryButtons;
    procedure FormShow(Sender: TObject);
    procedure actMenuExecute(Sender: TObject);
    procedure cardpanelMenuCardChange(Sender: TObject; PrevCard, NextCard: TCard);
    procedure actMappingFormExecute(Sender: TObject);
    procedure catmenuBaseButtonClicked(Sender: TObject;
      const Button: TButtonItem);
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
  System.MyUtils,
  Tools4D.Router,
  View.Principal;

{$R *.dfm}

procedure TViewMenu.actMenuExecute(Sender: TObject);
var
  LCaption: string;
begin
  LCaption := MappingName(TAction(Sender).Name);
  Component.CardPanel(cardpanelMenu).CardChange(Concat('card',LCaption));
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
  LCardName := MappingName(TCategoryButtons(Sender).Name);
  LCardPanel := TCardPanel(FindComponent(Concat('cardpanel',LCardName)));
  Component.CardPanel(LCardPanel).CardChange(Button.Index);
end;

procedure TViewMenu.ConfigMenu;
var
  i: Integer;
  j: Integer;
  LCardPanel: TComponent;
  LName: string;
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
  Forms.FormDock(AFormName,ViewMain.tabPrincipal,ViewMain.cardpanelPrincipal,Self);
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
