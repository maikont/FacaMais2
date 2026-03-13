unit View.Tab.Microrregiao;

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
  TViewTabMicroregiao = class(TViewBaseDBCad)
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
  ViewTabMicroregiao: TViewTabMicroregiao;

implementation

uses
  Controller.Tab.RegiaoMicroregiao,
  Model.Entidade.RegiaoMicroregiao,
  Unitool.Base.Router,
  Unitool.Base.Types;

{$R *.dfm}

{ TViewCadTabMicrorregiao }

procedure TViewTabMicroregiao.ConfigFields;
begin
  UNodusDB.Manager.DataSource(datasourceDB)
    .Field(dbeditID_REGIAO)
    .Field(dbeditNOME,[flRequired]);
end;

procedure TViewTabMicroregiao.DoSetFocus;
begin
  inherited;
  UComponent.Helper.SetFocus(dbeditNOME);
end;

procedure TViewTabMicroregiao.OnFormCreate;
begin
  FModelEntidade := TModelRegiaoMicroregiao.New(FConnection);
  FControllerCad := TControllerCadRegiaoMicroregiao.New(FModelEntidade.DataSet);
  inherited;
end;

initialization
  RegisterClass(TViewTabMicroregiao);

finalization
  UnRegisterClass(TViewTabMicroregiao);

end.
