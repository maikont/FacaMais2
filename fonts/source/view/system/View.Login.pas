unit View.Login;

interface

uses
  Winapi.Messages,
  Winapi.Windows,
  Model.Connection,
  System.Classes,
  System.ImageList,
  System.SysUtils,
  System.Variants,
  Vcl.Buttons,
  Vcl.Controls,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.Forms,
  Vcl.Graphics,
  Vcl.Imaging.pngimage,
  Vcl.ImgList,
  Vcl.StdCtrls,
  View.Base,
  View.Principal;

type
  TViewLogin = class(TViewBase)
    buttonClose: TSpeedButton;
    comboboxBancoDados: TComboBox;
    editSenha: TEdit;
    editUsuario: TEdit;
    imageIcon: TImage;
    labelBemVindo: TLabel;
    labelFacaMais: TLabel;
    labelLegenda: TLabel;
    labelLoginMensagem: TLabel;
    labelNomeBanco: TLabel;
    labelSenha: TLabel;
    labelUsuario: TLabel;
    labelVersao: TLabel;
    panelAcessar: TPanel;
    panelBancoDados: TPanel;
    panelBemVindo: TPanel;
    panelFechar: TPanel;
    panelForm: TPanel;
    panelImage: TPanel;
    panelLegenda: TPanel;
    panelLogin: TPanel;
    panelLoginButton: TPanel;
    panelLoginTop: TPanel;
    panelSenha: TPanel;
    panelSenhaLine: TPanel;
    panelSystem: TPanel;
    panelUsuario: TPanel;
    panelUsuarioLine: TPanel;
    panelUsuarioSenha: TPanel;
    procedure buttonCloseClick(Sender: TObject);
    procedure editSenhaEnter(Sender: TObject);
    procedure editSenhaExit(Sender: TObject);
    procedure editUsuarioEnter(Sender: TObject);
    procedure editUsuarioExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure panelAcessarClick(Sender: TObject);
  private
    { Private declarations }
    FCanClose: Boolean;
    FIniFilePath: string;
    FLoginPassed: Boolean;
    procedure ConfigForm;
    procedure LoadDataBase;
    procedure LoginCancel;
    procedure LoginRun;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent; const AIniFilePath: string); overload;
    function DoLogin(out ADataBase,AUserName,APassword: string): Boolean;
  end;

var
  ViewLogin: TViewLogin;

implementation

uses
  App.Manager,
  System.IniFiles,
  System.StrUtils,
  Unitool.Base,
  Unitool.Base.Router,
  View.Fundo;

{$R *.dfm}

{ TViewLogin }

procedure TViewLogin.LoadDataBase;
var
  LIniFile : TIniFile;
begin
  LIniFile := TIniFile.Create(FIniFilePath);
  LIniFile.ReadSections(comboboxBancoDados.Items);
  comboboxBancoDados.ItemIndex := 0;
  if Assigned(LIniFile) then LIniFile.Free;
end;

procedure TViewLogin.LoginCancel;
begin
  if Manager.NewMessage.Dialog('Encerrar aplicação','Deseja interrimper o processo de login?') then
    Self.ModalResult := mrAbort;
end;

procedure TViewLogin.LoginRun;
begin
  if (comboboxBancoDados.Text = '')
//     or (editUsuario.Text = '')
//     or (editSenha.Text = '')
  then
    Manager.NewMessage.Error('Login','Os campos Banco de Dados, Usuário e Senha devem ser preenchidos.')
  else
    Self.ModalResult := mrOk;
end;

procedure TViewLogin.buttonCloseClick(Sender: TObject);
begin
  LoginCancel;
end;

procedure TViewLogin.ConfigForm;
begin
  UComponent.Helper.RoundBorder(panelAcessar,5,5);
  labelVersao.Caption := SystemVersion;
  labelUsuario.Caption := '';
  labelSenha.Caption := '';
  LoadDataBase;
end;

constructor TViewLogin.Create(AOwner: TComponent; const AIniFilePath: string);
begin
  FIniFilePath := AIniFilePath;
  inherited Create(AOwner);
end;

function TViewLogin.DoLogin(out ADataBase,AUserName,APassword: string): Boolean;
begin
  Result := False;
  if not Assigned(Self) then
    Exit;
  try
    Self.Enabled := True;
    Self.ShowModal;
    Result := (Self.ModalResult = mrOk);
    if Result then
    begin
      ADataBase := comboboxBancoDados.Text;
      AUserName := UpperCase(editUsuario.Text);
      APassword := editSenha.Text;
    end;
  finally
    Self.Enabled := False;
  end;
end;

procedure TViewLogin.editSenhaEnter(Sender: TObject);
begin
  labelSenha.Caption := 'SENHA';
  panelSenhaLine.Color := $00C06700;
end;

procedure TViewLogin.editSenhaExit(Sender: TObject);
begin
  labelSenha.Caption := IfThen((editSenha.Text <> ''),'SENHA');
  panelSenhaLine.Color := $003F3F3F;
end;

procedure TViewLogin.editUsuarioEnter(Sender: TObject);
begin
  labelUsuario.Caption := 'USUÁRIO';
  panelUsuarioLine.Color := $00C06700;
end;

procedure TViewLogin.editUsuarioExit(Sender: TObject);
begin
  labelUsuario.Caption := IfThen((editUsuario.Text <> ''),'USUÁRIO');
  panelUsuarioLine.Color := $003F3F3F;
end;

procedure TViewLogin.FormCreate(Sender: TObject);
begin
  FCanClose := False;
  FLoginPassed := False;
  ConfigForm;
end;

procedure TViewLogin.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN: LoginRun;
    VK_ESCAPE: LoginCancel;
  end;
end;

procedure TViewLogin.FormShow(Sender: TObject);
begin
  comboboxBancoDados.SetFocus;
end;

procedure TViewLogin.panelAcessarClick(Sender: TObject);
begin
  LoginRun;
end;

end.
