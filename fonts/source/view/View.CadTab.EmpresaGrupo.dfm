inherited ViewCadTabEmpresaGrupo: TViewCadTabEmpresaGrupo
  Caption = '[1.2.1] Grupo Empresarial'
  ClientHeight = 226
  ClientWidth = 784
  Position = poDesigned
  ExplicitWidth = 800
  ExplicitHeight = 265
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
    Top = 177
    Width = 784
    ExplicitTop = 457
    ExplicitWidth = 784
    inherited panelCtrl: TPanel
      Width = 782
      ExplicitWidth = 782
    end
  end
  inherited panelLine02: TPanel
    Top = 173
    Width = 784
    ExplicitTop = 453
    ExplicitWidth = 784
  end
  inherited panelbarCadastro: TPanel
    Top = 151
    Width = 784
    inherited labelStbarCadastro: TLabel
      Width = 784
    end
  end
  inherited pageCadastro: TPageControl
    Width = 778
    Height = 105
    ActivePage = tabCadastro
    ExplicitWidth = 778
    ExplicitHeight = 280
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro1: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 764
        Height = 69
        CustomHint = BalloonHint
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 40
        ExplicitTop = 80
        ExplicitWidth = 185
        ExplicitHeight = 105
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
