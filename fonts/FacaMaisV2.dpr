program FacaMaisV2;

uses
  FastMM4,
  Vcl.Forms,
  Vcl.Styles,
  Vcl.Themes,
  Controller.CadTab.Functions in 'source\controller\Controller.CadTab.Functions.pas',
  Entidade.PESSOA in 'source\entidade\Entidade.PESSOA.pas',
  Entidade.PessoaContato in 'source\entidade\Entidade.PessoaContato.pas',
  Entidade.PessoaRep in 'source\entidade\Entidade.PessoaRep.pas',
  Entidade.PessoaRepComissao in 'source\entidade\Entidade.PessoaRepComissao.pas',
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
  Controller.Search.Pessoa in 'source\controller\Controller.Search.Pessoa.pas',
  Controller.CadTab.Pessoa in 'source\controller\Controller.CadTab.Pessoa.pas',
  Controller.Tables in 'source\controller\Controller.Tables.pas',
  View.CadTab.EmpresaGrupo in 'source\view\View.CadTab.EmpresaGrupo.pas' {ViewCadTabEmpresaGrupo},
  Entidade.EmpresaGrupo in 'source\entidade\Entidade.EmpresaGrupo.pas',
  Model.Entidade.EmpresaGrupo in 'source\model\Model.Entidade.EmpresaGrupo.pas',
  Model.Entidade.Interfaces in 'source\model\Model.Entidade.Interfaces.pas',
  Controller.Entidade in 'source\controller\Controller.Entidade.pas',
  Controller.Interfaces in 'source\controller\Controller.Interfaces.pas',
  Controller.Cad.EmpresaGrupo in 'source\controller\Controller.Cad.EmpresaGrupo.pas',
  Controller.Mapping.Entity in 'source\controller\Controller.Mapping.Entity.pas',
  Entidade.Empresa in 'source\entidade\Entidade.Empresa.pas',
  Model.Entidade.Empresa in 'source\model\Model.Entidade.Empresa.pas',
  View.CadTab.Empresa in 'source\view\View.CadTab.Empresa.pas' {ViewCadTabEmpresa},
  Controller.Cad.Empresa in 'source\controller\Controller.Cad.Empresa.pas',
  Controller.Cad.Comum in 'source\controller\Controller.Cad.Comum.pas',
  View.Base.Browser in 'source\view\base\View.Base.Browser.pas' {ViewBaseBrowser},
  Controller.Cad.Comum.KeyDown in 'source\controller\Controller.Cad.Comum.KeyDown.pas',
  Entidade.Cidade in 'source\entidade\Entidade.Cidade.pas',
  Model.Entidade.Cidade in 'source\model\Model.Entidade.Cidade.pas',
  View.CadTab.Cidade in 'source\view\View.CadTab.Cidade.pas' {ViewCadTabCidade},
  Controller.Cad.Cidade in 'source\controller\Controller.Cad.Cidade.pas',
  View.CadTab.Regiao in 'source\view\View.CadTab.Regiao.pas' {ViewCadTabRegiao},
  Controller.Cad.Regiao in 'source\controller\Controller.Cad.Regiao.pas',
  Entidade.Regiao in 'source\entidade\Entidade.Regiao.pas',
  Model.Entidade.Regiao in 'source\model\Model.Entidade.Regiao.pas',
  Controller.Cad.Estado in 'source\controller\Controller.Cad.Estado.pas',
  Controller.Cad.EstadoIcms in 'source\controller\Controller.Cad.EstadoIcms.pas',
  Controller.Cad.Pais in 'source\controller\Controller.Cad.Pais.pas',
  Controller.Cad.RegiaoMicroregiao in 'source\controller\Controller.Cad.RegiaoMicroregiao.pas',
  Entidade.Estado in 'source\entidade\Entidade.Estado.pas',
  Entidade.EstadoIcms in 'source\entidade\Entidade.EstadoIcms.pas',
  Entidade.Pais in 'source\entidade\Entidade.Pais.pas',
  Entidade.RegiaoMicroregiao in 'source\entidade\Entidade.RegiaoMicroregiao.pas',
  Model.Entidade.Estado in 'source\model\Model.Entidade.Estado.pas',
  Model.Entidade.EstadoIcms in 'source\model\Model.Entidade.EstadoIcms.pas',
  Model.Entidade.Pais in 'source\model\Model.Entidade.Pais.pas',
  Model.Entidade.RegiaoMicroregiao in 'source\model\Model.Entidade.RegiaoMicroregiao.pas',
  View.CadTab.Microrregiao in 'source\view\View.CadTab.Microrregiao.pas' {ViewCadTabMicroregiao},
  View.CadTab.Estado in 'source\view\View.CadTab.Estado.pas' {ViewCadTabEstado},
  View.CadTab.Pais in 'source\view\View.CadTab.Pais.pas' {ViewCadTabPais},
  Helper in 'source\helper\Helper.pas',
  Helper.Browser in 'source\helper\Helper.Browser.pas',
  Helper.Browser.Classes in 'source\helper\Helper.Browser.Classes.pas',
  Helper.GetValue in 'source\helper\Helper.GetValue.pas',
  View.CadCad.Pessoa in 'source\view\View.CadCad.Pessoa.pas' {ViewCadCadPessoa},
  View.CadTab.CondPagamento in 'source\view\View.CadTab.CondPagamento.pas' {ViewCadTabCondPagamento},
  Controller.Cad.CondPagto in 'source\controller\Controller.Cad.CondPagto.pas',
  Controller.Cad.CondPagtoDia in 'source\controller\Controller.Cad.CondPagtoDia.pas',
  Entidade.CondPagto in 'source\entidade\Entidade.CondPagto.pas',
  Entidade.CondPagtoDia in 'source\entidade\Entidade.CondPagtoDia.pas',
  Model.Entidade.CondPagtoDia in 'source\model\Model.Entidade.CondPagtoDia.pas',
  Model.Entidade.CondPagto in 'source\model\Model.Entidade.CondPagto.pas',
  View.CadCad.Pessoa.Cliente in 'source\view\View.CadCad.Pessoa.Cliente.pas' {ViewCadPessoaCliente};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := False;
  Application.CreateForm(TViewMain, ViewMain);
  Application.CreateForm(TViewCadPessoaCliente, ViewCadPessoaCliente);
  Application.Run;
  {<summary> Report Memory Leak: em mode de debug }
  ReportMemoryLeaksOnShutdown := (DebugHook <> 0);
  {<end_summary>}
end.
