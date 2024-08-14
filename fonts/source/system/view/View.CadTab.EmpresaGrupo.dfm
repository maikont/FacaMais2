inherited ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo
  Caption = '[1.2.1] Grupo Empresarial'
  ClientHeight = 211
  ClientWidth = 784
  ExplicitWidth = 800
  ExplicitHeight = 250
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
        inherited labelAcao: TLabel
          Left = 3
          Width = 66
          Height = 20
        end
      end
    end
  end
  inherited panelControleFundo: TPanel
    Top = 162
    Width = 784
    ExplicitTop = 162
    ExplicitWidth = 784
    inherited panelCtrl: TPanel
      Width = 782
      ExplicitWidth = 782
    end
  end
  inherited panelLine02: TPanel
    Top = 158
    Width = 784
    ExplicitTop = 158
    ExplicitWidth = 784
  end
  object panelGrupoEmpresa: TPanel [4]
    Left = 0
    Top = 72
    Width = 784
    Height = 83
    CustomHint = BalloonHint
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 4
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
    end
  end
end
