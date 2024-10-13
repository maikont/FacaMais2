inherited ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo
  Caption = '[1.2.1] Grupo Empresarial'
  ClientHeight = 506
  ClientWidth = 784
  Position = poDesigned
  ExplicitWidth = 800
  ExplicitHeight = 545
  TextHeight = 15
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
    Top = 438
    Width = 784
    ExplicitTop = 123
    ExplicitWidth = 784
    inherited panelCtrl: TPanel
      Width = 782
      ExplicitWidth = 782
    end
  end
  inherited panelLine02: TPanel
    Top = 434
    Width = 784
    ExplicitTop = 119
    ExplicitWidth = 784
  end
  inherited statusbarDB: TStatusBar
    Top = 487
    Width = 784
    ExplicitTop = 172
    ExplicitWidth = 784
  end
  inherited catCadastro: TCategoryButtons
    Width = 784
    ExplicitTop = 40
    ExplicitWidth = 784
  end
  inherited cardpanelCadastro: TCardPanel
    Width = 784
    Height = 368
    ExplicitLeft = 0
    ExplicitTop = 116
    ExplicitWidth = 784
    ExplicitHeight = 0
    inherited cardCadastro: TCard
      Width = 782
      Height = 366
      ExplicitLeft = 1
      ExplicitTop = 1
      ExplicitWidth = 782
      ExplicitHeight = 197
      inherited groupCadastro: TGroupBox
        Width = 782
        Height = 366
        ExplicitLeft = 0
        ExplicitTop = 48
        ExplicitWidth = 782
        ExplicitHeight = 265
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
end
