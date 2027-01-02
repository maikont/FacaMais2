unit View.Settings;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.Buttons,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.ImgList,
  Vcl.StdCtrls,
  View.Base;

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
