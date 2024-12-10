inherited ViewCadTabRegiao: TViewCadTabRegiao
  Caption = '[1.7] Regi'#227'o'
  ClientHeight = 261
  ClientWidth = 784
  ExplicitWidth = 800
  ExplicitHeight = 300
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    Width = 784
    ExplicitWidth = 824
    inherited panelTb: TPanel
      Width = 782
      ExplicitWidth = 822
      inherited panelTbHelp: TPanel
        Left = 682
        ExplicitLeft = 722
        inherited panelLegenda: TPanel
          inherited labelAcao: TLabel
            Width = 66
            Height = 17
          end
        end
      end
    end
  end
  inherited panelControleFundo: TPanel
    Top = 212
    Width = 784
    ExplicitTop = 267
    ExplicitWidth = 824
    inherited panelCtrl: TPanel
      Width = 782
      ExplicitWidth = 822
    end
  end
  inherited panelLine02: TPanel
    Top = 189
    Width = 784
    ExplicitTop = 244
    ExplicitWidth = 824
  end
  inherited panelbarCadastro: TPanel
    Top = 193
    Width = 784
    ExplicitTop = 248
    ExplicitWidth = 824
    inherited labelStbarCadastro: TLabel
      Width = 784
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    Width = 778
    Height = 140
    ActivePage = tabCadastro
    ExplicitWidth = 818
    ExplicitHeight = 195
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupboxCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 764
        Height = 104
        CustomHint = BalloonHint
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 56
        ExplicitTop = 40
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
          Width = 300
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 0
        end
      end
    end
  end
end
