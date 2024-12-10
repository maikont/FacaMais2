unit View.CadTab.Pais;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, System.Actions,
  Vcl.ActnList, Vcl.Menus, Data.DB, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls;

type
  TViewTabCadPais = class(TViewBaseDBCad)
    tabCadastro: TTabSheet;
    groupCadastro: TGroupBox;
    labelNOME: TLabel;
    labelABREVIACAO: TLabel;
    labelSIGLA: TLabel;
    labelCOD_SISCOMEX: TLabel;
    dbeditNOME: TDBEdit;
    dbeditSIGLA: TDBEdit;
    dbeditABREVIACAO: TDBEdit;
    dbeditCOD_SISCOMEX: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ViewTabCadPais: TViewTabCadPais;

implementation

{$R *.dfm}
initialization
  RegisterClass(TViewTabCadPais);

finalization
  UnRegisterClass(TViewTabCadPais);

end.
