unit View.CadTab.Regiao;

interface

uses
  // Winapi
  Winapi.Messages,
  Winapi.Windows,
  //
  Data.DB,
  System.Actions,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.ActnList,
  Vcl.Buttons,
  Vcl.ComCtrls,
  Vcl.Controls,
  Vcl.DBCtrls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.ImgList,
  Vcl.Mask,
  Vcl.Menus,
  Vcl.StdCtrls,
  View.Base.DB.Cad;

type
  TViewCadTabRegiao = class(TViewBaseDBCad)
    tabCadastro: TTabSheet;
    groupboxCadastro: TGroupBox;
    labelNOME: TLabel;
    dbeditNOME: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
  protected
    { Protected declarations }
    procedure OnFormCreate; override;
    procedure ConfigFields; override;
    procedure DoSetFocus; override;
  end;

var
  ViewCadTabRegiao: TViewCadTabRegiao;

implementation

uses
  Controller.Cad.Comum,
  Controller.Cad.Regiao,
  Model.Entidade.Regiao,
  System.MyUtils,
  System.StrUtils,
  Tools4D,
  Tools4D.Router,
  Tools4D.Types;

{$R *.dfm}

{ TViewCadTabRegiao }

procedure TViewCadTabRegiao.ConfigFields;
begin
  Database.Config(datasourceDB)
    .Field(dbeditNOME,[flRequired]);
end;

procedure TViewCadTabRegiao.DoSetFocus;
begin
  inherited;
  Component.SetFocus(dbeditNOME);
end;

procedure TViewCadTabRegiao.OnFormCreate;
begin
  FModelEntidade := TModelRegiao.New(FConnection);
  FControllerCad := TControllerCadRegiao.New(FModelEntidade.DataSet);

  inherited;
end;

initialization
  RegisterClass(TViewCadTabRegiao);

finalization
  UnRegisterClass(TViewCadTabRegiao);

end.
