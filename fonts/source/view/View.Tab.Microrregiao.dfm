inherited ViewTabMicroregiao: TViewTabMicroregiao
  Caption = 'Microregi'#227'o'
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    ExplicitWidth = 1344
    inherited panelTb: TPanel
      ExplicitWidth = 1342
      inherited panelTbHelp: TPanel
        ExplicitLeft = 1242
      end
    end
  end
  inherited panelControleFundo: TPanel
    ExplicitTop = 533
    ExplicitWidth = 1344
    inherited panelCtrl: TPanel
      ExplicitWidth = 1342
    end
  end
  inherited panelLine02: TPanel
    ExplicitTop = 510
    ExplicitWidth = 1344
  end
  inherited panelbarCadastro: TPanel
    ExplicitTop = 514
    ExplicitWidth = 1344
  end
  inherited pageCadastro: TPageControl
    ActivePage = tabCadastro
    ExplicitWidth = 1338
    ExplicitHeight = 461
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 1324
        Height = 425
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
