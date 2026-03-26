unit View.Settings;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base, System.ImageList, Vcl.ImgList,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons;

type
  TViewSystemSettings = class(TViewBase)
    pagecontrolSettings: TPageControl;
    panelControls: TPanel;
    tabsheetSistema: TTabSheet;
    panelSistema01: TPanel;
    cbPerMultAba: TCheckBox;
    buttonSalvar: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ViewSystemSettings: TViewSystemSettings;

implementation

{$R *.dfm}

end.
