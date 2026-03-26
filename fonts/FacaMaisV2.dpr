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
  View.CadEmpresaGrupo in 'source\view\View.CadEmpresaGrupo.pas' {ViewCadEmpresaGrupo},
  Controller.Entidade in 'source\controller\Controller.Entidade.pas',
  Controller.Interfaces in 'source\controller\Controller.Interfaces.pas',
  Controller.Mapping.Entity in 'source\controller\Controller.Mapping.Entity.pas',
  View.CadEmpresa in 'source\view\View.CadEmpresa.pas' {ViewCadEmpresa},
  Controller.Cad.Comum in 'source\controller\Controller.Cad.Comum.pas',
  View.Base.Browser in 'source\view\base\View.Base.Browser.pas' {ViewBaseBrowser},
  Controller.Cad.ComumKeyDown in 'source\controller\Controller.Cad.ComumKeyDown.pas',
  App.Browser in 'source\application\App.Browser.pas',
  App.Browser.Tables in 'source\application\App.Browser.Tables.pas',
  App.GetValue in 'source\application\App.GetValue.pas',
  App.Manager in 'source\application\App.Manager.pas',
  Controller.CadEmpresa in 'source\controller\Controller.CadEmpresa.pas',
  Entidade.CadEmpresa in 'source\entidade\Entidade.CadEmpresa.pas',
  Model.Entidade.CadEmpresa in 'source\model\Model.Entidade.CadEmpresa.pas',
  Model.Entidade.Interfaces in 'source\model\Model.Entidade.Interfaces.pas',
  Entidade.CadEmpresaGrupo in 'source\entidade\Entidade.CadEmpresaGrupo.pas',
  Model.Entidade.CadEmpresaGrupo in 'source\model\Model.Entidade.CadEmpresaGrupo.pas',
  Controller.CadEmpresaGrupo in 'source\controller\Controller.CadEmpresaGrupo.pas',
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
