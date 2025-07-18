inherited ViewCadTabCidade: TViewCadTabCidade
  Caption = '[1.2.5] Cidade'
  ClientHeight = 303
  ClientWidth = 884
  ExplicitWidth = 900
  ExplicitHeight = 342
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    Width = 884
    ExplicitWidth = 1344
    inherited panelTb: TPanel
      Width = 882
      ExplicitWidth = 1342
      inherited panelTbHelp: TPanel
        Left = 782
        ExplicitLeft = 1242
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
    Top = 254
    Width = 884
    ExplicitTop = 254
    ExplicitWidth = 1344
    inherited panelCtrl: TPanel
      Width = 882
      ExplicitWidth = 1342
    end
  end
  inherited panelLine02: TPanel
    Top = 231
    Width = 884
    ExplicitTop = 231
    ExplicitWidth = 1344
  end
  inherited panelbarCadastro: TPanel
    Top = 235
    Width = 884
    ExplicitTop = 235
    ExplicitWidth = 1344
    inherited labelStbarCadastro: TLabel
      Width = 884
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    Width = 878
    Height = 182
    ActivePage = tabCadastro
    ExplicitWidth = 1338
    ExplicitHeight = 182
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 864
        Height = 146
        CustomHint = BalloonHint
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 1324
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
        object dbeditNOME: TDBEdit
          Left = 10
          Top = 25
          Width = 500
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
        object dbeditID_MICROREGIAO: TDBEdit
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
        object editESTADO: TEdit
          Left = 60
          Top = 65
          Width = 250
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766122
          ReadOnly = True
          TabOrder = 3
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
          TabOrder = 4
        end
      end
    end
  end
end
