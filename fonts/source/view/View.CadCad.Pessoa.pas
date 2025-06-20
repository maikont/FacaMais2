unit View.CadCad.Pessoa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, View.Base.DB.Cad, System.Actions,
  Vcl.ActnList, Vcl.Menus, Data.DB, System.ImageList, Vcl.ImgList, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TViewCadCadPessoa = class(TViewBaseDBCad)
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ViewCadCadPessoa: TViewCadCadPessoa;

implementation

{$R *.dfm}

end.
