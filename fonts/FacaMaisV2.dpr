program FacaMaisV2;

uses
  FastMM4,
  Vcl.Forms,
  Vcl.Styles,
  Vcl.Themes,
  Controller.CadTab.Functions in 'source\main\controller\Controller.CadTab.Functions.pas',
  Entidade.Pessoa in 'source\system\entity\Entidade.Pessoa.pas',
  Entidade.PessoaContato in 'source\system\entity\Entidade.PessoaContato.pas',
  Entidade.PessoaRep in 'source\system\entity\Entidade.PessoaRep.pas',
  Entidade.PessoaRepComissao in 'source\system\entity\Entidade.PessoaRepComissao.pas',
  Model.Connection in 'source\main\model\Model.Connection.pas' {modelConnection: TDataModule},
  View.Base in 'source\main\view\View.Base.pas' {ViewBase},
  View.Base.DB in 'source\main\view\View.Base.DB.pas' {ViewBaseDB},
  View.Base.DB.Cad in 'source\main\view\View.Base.DB.Cad.pas' {ViewBaseDBCad},
  View.Base.DB.List in 'source\main\view\View.Base.DB.List.pas' {ViewBaseList},
  View.CadCad.Pessoa in 'source\system\view\View.CadCad.Pessoa.pas' {ViewCadCadPessoa},
  View.Fundo in 'source\main\view\View.Fundo.pas' {ViewFundo},
  View.Login in 'source\main\view\View.Login.pas' {ViewLogin},
  View.Main in 'source\main\view\View.Main.pas' {ViewMain},
  View.Menu in 'source\main\view\View.Menu.pas' {ViewMenu},
  View.Settings in 'source\main\view\View.Settings.pas' {ViewSystemSettings},
  Search.Pessoa in 'source\system\search\Search.Pessoa.pas',
  Controller.CadTab.Pessoa in 'source\system\controller\Controller.CadTab.Pessoa.pas',
  Controller.Tables in 'source\system\controller\Controller.Tables.pas',
  System.MyUtils in 'source\main\controller\System.MyUtils.pas',
  View.CadTab.EmpresaGrupo in 'source\system\view\View.CadTab.EmpresaGrupo.pas' {ViewCadTabEmpresaGrupo},
  Entidade.EmpresaGrupo in 'source\system\entity\Entidade.EmpresaGrupo.pas',
  Controller.CadTab.EmpresaGrupo in 'source\system\controller\Controller.CadTab.EmpresaGrupo.pas',
  Model.Entidade.EmpresaGrupo in 'source\system\model\Model.Entidade.EmpresaGrupo.pas',
  Controller.Entidade.Interfaces in 'source\controller\Controller.Entidade.Interfaces.pas',
  Controller.Entidade.Pessoa in 'source\controller\Controller.Entidade.Pessoa.pas';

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
