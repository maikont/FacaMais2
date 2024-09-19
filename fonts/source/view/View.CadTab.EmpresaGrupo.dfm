inherited ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo
  Caption = '[1.2.1] Grupo Empresarial'
  ClientHeight = 181
  ClientWidth = 784
  Position = poDesigned
  ExplicitWidth = 800
  ExplicitHeight = 220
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
    end
  end
  inherited panelControleFundo: TPanel
    Top = 132
    Width = 784
    ExplicitTop = 147
    ExplicitWidth = 784
    inherited panelCtrl: TPanel
      Width = 782
      ExplicitWidth = 782
    end
  end
  inherited panelLine02: TPanel
    Top = 128
    Width = 784
    ExplicitTop = 143
    ExplicitWidth = 784
  end
  inherited panelCadastro: TPanel
    Width = 784
    Height = 78
    ExplicitWidth = 784
    ExplicitHeight = 68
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
    object dbcheckboxINATIVO: TDBCheckBox
      Left = 5
      Top = 45
      Width = 97
      Height = 17
      CustomHint = BalloonHint
      Caption = 'Inativo'
      TabOrder = 1
      ValueChecked = 'S'
      ValueUnchecked = 'N'
    end
  end
end
