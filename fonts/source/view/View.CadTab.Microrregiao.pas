unit View.CadTab.Microrregiao;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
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
  TViewCadTabMicroregiao = class(TViewBaseDBCad)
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
  ViewCadTabMicroregiao: TViewCadTabMicroregiao;

implementation

uses
  Controller.Cad.RegiaoMicroregiao,
  Model.Entidade.RegiaoMicroregiao,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabMicrorregiao }

procedure TViewCadTabMicroregiao.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditID_REGIAO)
    .Field(dbeditNOME,[flRequired]);
end;

procedure TViewCadTabMicroregiao.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewCadTabMicroregiao.OnFormCreate;
begin
  FModelEntidade := TModelRegiaoMicroregiao.New(FConnection);
  FControllerCad := TControllerCadRegiaoMicroregiao.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewCadTabMicroregiao);

finalization
  UnRegisterClass(TViewCadTabMicroregiao);

end.
