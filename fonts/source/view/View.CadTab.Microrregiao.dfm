inherited ViewCadTabMicrorregiao: TViewCadTabMicrorregiao
  Caption = '[1.7.1] Microrregi'#227'o'
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    ExplicitWidth = 784
    inherited panelTb: TPanel
      ExplicitWidth = 782
      inherited panelTbHelp: TPanel
        ExplicitLeft = 682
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
    ExplicitTop = 212
    ExplicitWidth = 784
    inherited panelCtrl: TPanel
      ExplicitWidth = 782
    end
  end
  inherited panelLine02: TPanel
    ExplicitTop = 189
    ExplicitWidth = 784
  end
  inherited panelbarCadastro: TPanel
    ExplicitTop = 193
    inherited labelStbarCadastro: TLabel
      Width = 784
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    ActivePage = tabCadastro
    ExplicitWidth = 778
    ExplicitHeight = 140
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 764
        Height = 104
        CustomHint = BalloonHint
        Align = alClient
        TabOrder = 0
        object labelNOME: TLabel
          Left = 10
          Top = 10
          Width = 33
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Nome'
        end
        object labelREGIAO: TLabel
          Left = 10
          Top = 50
          Width = 36
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Regi'#227'o'
        end
        object dbeditNOME: TDBEdit
          Left = 10
          Top = 25
          Width = 300
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 0
        end
        object dbeditID_REGIAO: TDBEdit
          Left = 10
          Top = 65
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 1
          OnEnter = editIdEnter
          OnExit = editIdExit
          OnKeyDown = editIdKeyDown
        end
        object editREGIAO: TEdit
          Left = 60
          Top = 65
          Width = 250
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766378
          ReadOnly = True
          TabOrder = 2
        end
      end
    end
  end
end
