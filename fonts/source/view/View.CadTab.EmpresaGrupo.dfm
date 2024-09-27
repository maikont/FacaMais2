inherited ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo
  Caption = '[1.2.1] Grupo Empresarial'
  ClientHeight = 169
  ClientWidth = 784
  Position = poDesigned
  ExplicitWidth = 800
  ExplicitHeight = 208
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
        ExplicitLeft = 814
      end
      inherited dbcheckboxINATIVO: TDBCheckBox
        Width = 78
        ExplicitWidth = 78
      end
    end
  end
  inherited panelControleFundo: TPanel
    Top = 101
    Width = 784
    ExplicitTop = 113
    ExplicitWidth = 784
    inherited panelCtrl: TPanel
      Width = 782
      ExplicitWidth = 782
    end
  end
  inherited panelLine02: TPanel
    Top = 97
    Width = 784
    ExplicitTop = 109
    ExplicitWidth = 784
  end
  inherited panelCadastro: TPanel
    Width = 784
    Height = 47
    ExplicitLeft = -1
    ExplicitTop = 46
    ExplicitWidth = 784
    ExplicitHeight = 59
    object labelNOME: TLabel
      Left = 5
      Top = 0
      Width = 33
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Nome'
    end
    object dbeditNOME: TDBEdit
      Left = 5
      Top = 15
      Width = 400
      Height = 23
      CustomHint = BalloonHint
      CharCase = ecUpperCase
      TabOrder = 0
    end
  end
  inherited statusbarDB: TStatusBar
    Top = 150
    Width = 784
    ExplicitTop = 162
    ExplicitWidth = 784
  end
end
