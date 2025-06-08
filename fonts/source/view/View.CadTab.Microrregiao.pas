unit View.CadTab.Microrregiao;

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
  TViewCadTabMicrorregiao = class(TViewBaseDBCad)
    dbeditID_REGIAO: TDBEdit;
    dbeditNOME: TDBEdit;
    editREGIAO: TEdit;
    groupCadastro: TGroupBox;
    labelNOME: TLabel;
    labelREGIAO: TLabel;
    tabCadastro: TTabSheet;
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
  ViewCadTabMicrorregiao: TViewCadTabMicrorregiao;

implementation

uses
  Controller.Cad.RegiaoMicrorregiao,
  Model.Entidade.RegiaoMicrorregiao,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabMicrorregiao }

procedure TViewCadTabMicrorregiao.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditID_REGIAO)
    .Field(dbeditNOME,[flRequired]);
end;

procedure TViewCadTabMicrorregiao.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewCadTabMicrorregiao.OnFormCreate;
begin
  FModelEntidade := TModelRegiaoMicrorregiao.New(FConnection);
  FControllerCad := TControllerCadRegiaoMicrorregiao.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadTabMicrorregiao);

finalization
  UnRegisterClass(TViewCadTabMicrorregiao);

end.
