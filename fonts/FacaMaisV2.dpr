program FacaMaisV2;

uses
  FastMM4,
  Vcl.Forms,
  Vcl.Styles,
  Vcl.Themes,
  Controller.Cad.Functions in 'source\controller\Controller.Cad.Functions.pas',
  Model.Connection in 'source\model\Model.Connection.pas' {modelConnection: TDataModule},
  View.Base in 'source\view\base\View.Base.pas' {ViewBase},
  View.Base.DB in 'source\view\base\View.Base.DB.pas' {ViewBaseDB},
  View.Base.DB.Cad in 'source\view\base\View.Base.DB.Cad.pas' {ViewBaseDBCad},
  View.Base.DB.List in 'source\view\base\View.Base.DB.List.pas' {ViewBaseList},
  View.Fundo in 'source\view\system\View.Fundo.pas' {ViewFundo},
  View.Login in 'source\view\system\View.Login.pas' {ViewLogin},
  View.Principal in 'source\view\system\View.Principal.pas' {ViewMain},
  View.Menu in 'source\view\system\View.Menu.pas' {ViewMenu},
  View.Settings in 'source\view\system\View.Settings.pas' {ViewSystemSettings},
  Controller.Tables in 'source\controller\Controller.Tables.pas',
  Controller.Entidade in 'source\controller\Controller.Entidade.pas',
  Controller.Interfaces in 'source\controller\Controller.Interfaces.pas',
  Controller.Mapping.Entity in 'source\controller\Controller.Mapping.Entity.pas',
  Controller.Cad.Comum in 'source\controller\Controller.Cad.Comum.pas',
  View.Base.Browser in 'source\view\base\View.Base.Browser.pas' {ViewBaseBrowser},
  Controller.Cad.ComumKeyDown in 'source\controller\Controller.Cad.ComumKeyDown.pas',
  App.Browser in 'source\application\App.Browser.pas',
  App.Browser.Tables in 'source\application\App.Browser.Tables.pas',
  App.GetValue in 'source\application\App.GetValue.pas',
  App.Manager in 'source\application\App.Manager.pas',
  Model.Entidade.Interfaces in 'source\model\Model.Entidade.Interfaces.pas',
  Controller.Cad.Manager in 'source\controller\Controller.Cad.Manager.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := False;
  Application.CreateForm(TViewMain, ViewMain);
  Application.Run;
  {<summary> Report Memory Leak: em mode de debug }
  ReportMemoryLeaksOnShutdown := (DebugHook <> 0);
  {<end_summary>}
end.
