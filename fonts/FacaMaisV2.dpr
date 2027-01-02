program FacaMaisV2;

uses
  FastMM4,
  Vcl.Forms,
  Vcl.Styles,
  Vcl.Themes,
  Controller.Cad.Functions in 'source\core\controllers\Controller.Cad.Functions.pas',
  Model.Connection in 'source\core\database\Model.Connection.pas' {modelConnection: TDataModule},
  View.Base in 'source\core\ui\View.Base.pas' {ViewBase},
  View.Base.DB in 'source\core\ui\View.Base.DB.pas' {ViewBaseDB},
  View.Base.DB.Cad in 'source\core\ui\View.Base.DB.Cad.pas' {ViewBaseDBCad},
  View.Base.DB.List in 'source\core\ui\View.Base.DB.List.pas' {ViewBaseList},
  View.Fundo in 'source\application\main\View.Fundo.pas' {ViewFundo},
  View.Login in 'source\application\initialization\View.Login.pas' {ViewLogin},
  View.Principal in 'source\application\main\View.Principal.pas' {ViewMain},
  View.Menu in 'source\application\navigation\View.Menu.pas' {ViewMenu},
  View.Settings in 'source\application\configuration\View.Settings.pas' {ViewSystemSettings},
  Controller.Tables in 'source\core\database\Controller.Tables.pas',
  Controller.Entidade in 'source\core\controllers\Controller.Entidade.pas',
  Controller.Interfaces in 'source\core\interfaces\Controller.Interfaces.pas',
  Controller.Mapping.Entity in 'source\core\entities\Controller.Mapping.Entity.pas',
  Controller.Cad.Comum in 'source\core\controllers\Controller.Cad.Comum.pas',
  View.Base.Browser in 'source\core\ui\View.Base.Browser.pas' {ViewBaseBrowser},
  Controller.Cad.ComumKeyDown in 'source\core\controllers\Controller.Cad.ComumKeyDown.pas',
  Model.Entidade.Interfaces in 'source\core\interfaces\Model.Entidade.Interfaces.pas',
  Controller.Cad.Manager in 'source\core\controllers\Controller.Cad.Manager.pas';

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
