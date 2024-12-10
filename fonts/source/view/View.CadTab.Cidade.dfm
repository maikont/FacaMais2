inherited ViewCadTabCidade: TViewCadTabCidade
  Caption = '[1.2.5] Cidade'
  ClientHeight = 341
  ExplicitHeight = 380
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
    Top = 292
    ExplicitTop = 292
    ExplicitWidth = 784
    inherited panelCtrl: TPanel
      ExplicitWidth = 782
    end
  end
  inherited panelLine02: TPanel
    Top = 269
    ExplicitTop = 269
    ExplicitWidth = 784
  end
  inherited panelbarCadastro: TPanel
    Top = 273
    ExplicitTop = 273
    inherited labelStbarCadastro: TLabel
      Width = 784
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    Height = 220
    ActivePage = tabCadastro
    ExplicitWidth = 778
    ExplicitHeight = 220
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 764
        Height = 184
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
        object labelID_ESTADO: TLabel
          Left = 10
          Top = 50
          Width = 35
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Estado'
        end
        object labelID_MICROREGIAO: TLabel
          Left = 10
          Top = 90
          Width = 64
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Microregi'#227'o'
        end
        object labelNOME_COMPLETO: TLabel
          Left = 10
          Top = 130
          Width = 89
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Nome Completo'
        end
        object dbeditNOME: TDBEdit
          Left = 10
          Top = 25
          Width = 300
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 0
        end
        object dbeditID_ESTADO: TDBEdit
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
        object dbeditID_MICRORREGIAO: TDBEdit
          Left = 10
          Top = 105
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 2
          OnEnter = editIdEnter
          OnExit = editIdExit
          OnKeyDown = editIdKeyDown
        end
        object dbeditNOME_COMPLETO: TDBEdit
          Left = 10
          Top = 145
          Width = 300
          Height = 23
          CustomHint = BalloonHint
          Color = 16765610
          TabOrder = 3
        end
        object editESTADO: TEdit
          Left = 60
          Top = 65
          Width = 250
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766122
          ReadOnly = True
          TabOrder = 4
        end
        object editMICROREGIAO: TEdit
          Left = 60
          Top = 105
          Width = 250
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766378
          ReadOnly = True
          TabOrder = 5
        end
      end
    end
  end
end
