inherited ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo
  Caption = '[1.2.1] Grupo Empresarial'
  ClientHeight = 191
  ClientWidth = 784
  Position = poDesigned
  ExplicitWidth = 800
  ExplicitHeight = 230
  TextHeight = 15
  inherited panelLine01: TPanel
    Width = 784
    ExplicitWidth = 784
  end
  inherited panelToolBarFundo: TPanel
    Width = 784
    ExplicitWidth = 784
    inherited panelTb: TPanel
      Width = 782
      ExplicitWidth = 782
      inherited panelTbHelp: TPanel
        Left = 682
        ExplicitLeft = 682
      end
      inherited dbcheckboxINATIVO: TDBCheckBox
        Width = 78
        ExplicitWidth = 78
      end
    end
  end
  inherited panelControleFundo: TPanel
    Top = 123
    Width = 784
    ExplicitTop = 101
    ExplicitWidth = 784
    inherited panelCtrl: TPanel
      Width = 782
      ExplicitWidth = 782
    end
  end
  inherited panelLine02: TPanel
    Top = 119
    Width = 784
    ExplicitTop = 97
    ExplicitWidth = 784
  end
  inherited statusbarDB: TStatusBar
    Top = 172
    Width = 784
    ExplicitTop = 150
    ExplicitWidth = 784
  end
  inherited pageCadastro: TPageControl
    Width = 784
    Height = 69
    ActivePage = tabCadastro
    ExplicitTop = 160
    ExplicitWidth = 784
    ExplicitHeight = 109
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      TabVisible = False
      object labelNOME: TLabel
        Left = 10
        Top = 10
        Width = 33
        Height = 15
        CustomHint = BalloonHint
        Caption = 'Nome'
      end
      object dbeditNOME: TDBEdit
        Left = 10
        Top = 25
        Width = 400
        Height = 23
        CustomHint = BalloonHint
        CharCase = ecUpperCase
        TabOrder = 0
      end
    end
  end
end
